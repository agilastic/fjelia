"""Uploads the App Store header and search-results images to the app's
Asset Library through the App Store Connect API and places them on the
version being prepared. Nothing is submitted for review: they go live with
the next version submission.

  ASC_KEY_ID=… ASC_ISSUER_ID=… ASC_KEY_PATH=…/AuthKey_….p8 \\
    python upload.py inspect     # read only: app, library, placements, version
  … python upload.py library     # upload both to the Asset Library only
  … python upload.py upload      # upload both and place them on the version

Needs: pyjwt, cryptography, requests.
"""

import json
import os
import sys
import time
from pathlib import Path

import jwt
import requests

API = "https://api.appstoreconnect.apple.com"
BUNDLE_ID = "de.ebeling-hoppe.fjelia"
HERE = Path(__file__).resolve().parent
# From GET /v1/appAssetLibraryRefData.
PLACEMENTS = {"header": "PRODUCT_PAGE_HEADER_ASSET", "search": "APP_STORE_SEARCH_RESULTS_ASSET"}
IMAGES = {
    "header": HERE.parent / "fjelia-appstore-header-3840x1646.png",
    "search": HERE.parent / "fjelia-appstore-search-3840x2560.png",
}


def token():
    key = Path(os.environ["ASC_KEY_PATH"]).read_text()
    now = int(time.time())
    return jwt.encode(
        {"iss": os.environ["ASC_ISSUER_ID"], "iat": now, "exp": now + 15 * 60,
         "aud": "appstoreconnect-v1"},
        key, algorithm="ES256", headers={"kid": os.environ["ASC_KEY_ID"], "typ": "JWT"},
    )


def call(method, path, body=None, params=None):
    r = requests.request(
        method, API + path, params=params,
        headers={"Authorization": f"Bearer {token()}", "Content-Type": "application/json"},
        data=None if body is None else json.dumps(body), timeout=60,
    )
    if r.status_code >= 400:
        sys.exit(f"{method} {path}: {r.status_code}\n{r.text}")
    return r.json() if r.text else {}


def app():
    # The filter also matches longer ids (the Races app): take the exact one.
    found = [a for a in call("GET", "/v1/apps", params={"filter[bundleId]": BUNDLE_ID})["data"]
             if a["attributes"]["bundleId"] == BUNDLE_ID]
    if not found:
        sys.exit(f"No app with bundle id {BUNDLE_ID}")
    return found[0]


def editable_version(app_id):
    versions = call("GET", f"/v1/apps/{app_id}/appStoreVersions",
                    params={"filter[platform]": "IOS", "limit": 10})["data"]
    editable = {"PREPARE_FOR_SUBMISSION", "DEVELOPER_REJECTED", "REJECTED",
                "METADATA_REJECTED", "INVALID_BINARY"}
    for v in versions:
        state = v["attributes"].get("appVersionState") or v["attributes"].get("appStoreState")
        if state in editable:
            return v
    return None


def inspect():
    a = app()
    print("app", a["id"], a["attributes"]["name"])
    library = call("GET", f"/v1/apps/{a['id']}/assetLibrary")["data"]
    print("asset library", library["id"])
    ref = call("GET", "/v1/appAssetLibraryRefData")
    attrs = ref["data"][0]["attributes"]
    print("ref keys", list(attrs))
    for k, v in attrs.items():
        if k != "features":
            print(k, json.dumps(v)[:1500])
    v = editable_version(a["id"])
    if v is None:
        print("no version being prepared: create one in App Store Connect first")
        return
    print("version", v["attributes"]["versionString"], v["id"])
    for loc in call("GET", f"/v1/appStoreVersions/{v['id']}/appStoreVersionLocalizations")["data"]:
        print("  localization", loc["attributes"]["locale"], loc["id"])


def reserve_and_upload(library_id, path):
    data = path.read_bytes()
    image = call("POST", "/v1/appAssetLibraryImages", {"data": {
        "type": "appAssetLibraryImages",
        "attributes": {"fileName": path.name, "fileSize": len(data),
                       "category": "CREATIVE_ASSETS",
                       "referenceName": path.stem},
        "relationships": {"assetLibrary": {"data": {"type": "appAssetLibraries", "id": library_id}}},
    }})["data"]
    for op in image["attributes"]["uploadOperations"]:
        part = data[op["offset"]:op["offset"] + op["length"]]
        r = requests.request(op["method"], op["url"], data=part, timeout=120,
                             headers={h["name"]: h["value"] for h in op.get("requestHeaders", [])})
        if r.status_code >= 400:
            sys.exit(f"upload of {path.name}: {r.status_code} {r.text}")
    call("PATCH", f"/v1/appAssetLibraryImages/{image['id']}", {"data": {
        "type": "appAssetLibraryImages", "id": image["id"], "attributes": {"uploaded": True}}})
    for _ in range(60):
        state = call("GET", f"/v1/appAssetLibraryImages/{image['id']}")["data"]["attributes"]
        print(" ", path.name, state.get("state"))
        if state.get("state") == "PREPARE_FOR_SUBMISSION":
            return image["id"]
        if state.get("state") == "FAILED":
            sys.exit(f"{path.name} failed: {state.get('stateDetails')}")
        time.sleep(5)
    sys.exit(f"{path.name}: still processing; run again later")


def library_only():
    """Uploads both images to the Asset Library, placed nowhere yet."""
    a = app()
    library = call("GET", f"/v1/apps/{a['id']}/assetLibrary")["data"]["id"]
    for name, path in IMAGES.items():
        print(name, "uploaded:", reserve_and_upload(library, path))


def upload():
    a = app()
    library = call("GET", f"/v1/apps/{a['id']}/assetLibrary")["data"]["id"]
    v = editable_version(a["id"])
    if v is None:
        sys.exit("No version being prepared: create one in App Store Connect first")
    ids = {name: reserve_and_upload(library, path) for name, path in IMAGES.items()}
    locs = call("GET", f"/v1/appStoreVersions/{v['id']}/appStoreVersionLocalizations")["data"]
    for loc in locs:
        for name, image_id in ids.items():
            attributes = {"placementType": PLACEMENTS[name], "placementGroup": "DEFAULT_PROFILE"}
            call("POST", "/v1/appAssetLibraryPlacements", {"data": {
                "type": "appAssetLibraryPlacements",
                "attributes": attributes,
                "relationships": {
                    "image": {"data": {"type": "appAssetLibraryImages", "id": image_id}},
                    "appStoreVersionLocalization": {"data": {
                        "type": "appStoreVersionLocalizations", "id": loc["id"]}},
                },
            }})
            print("placed", name, "on", loc["attributes"]["locale"])


if __name__ == "__main__":
    {"inspect": inspect, "library": library_only, "upload": upload}[sys.argv[1] if len(sys.argv) > 1 else "inspect"]()
