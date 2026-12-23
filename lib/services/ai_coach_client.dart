import 'dart:async';
import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart' show kDebugMode;

import '../config/fjelia_pro.dart';
import '../config/free_ai.dart';

import 'package:foundation_models_framework/foundation_models_framework.dart';
import 'package:fjelia_service_api/fjelia_service_api.dart';
import 'package:http/http.dart' as http;

import 'package:fjelia_core/services/toon_compact.dart';
import 'package:fjelia_core/services/chat_history.dart';
import 'package:fjelia_core/services/ai_coach_rules.dart';
import 'ai_response_cache.dart';
import 'ai_coach_settings.dart';
import 'apple_coach_request.dart';
import 'briefing_brief.dart';
import 'briefing_consent.dart' show ProBriefing;
import 'briefing_facts_text.dart';
import 'briefing_text.dart';
import 'coach_language.dart';
import 'package:fjelia_core/services/coach_memory_context.dart';
import 'coach_tasks.dart';
import 'fjelia_pro.dart';
import 'local_model_service.dart';
import 'local_coach_reply.dart';
import '../l10n/l10n_ext.dart';
import 'package:fjelia_core/models/chat_message.dart';
import 'package:fjelia_core/utils/log.dart';
export 'package:fjelia_core/models/chat_message.dart';
export 'apple_coach_request.dart' show AiCoachException;

const _coachPrompt =
    'You are FjeliaAI — a cautious, knowledgeable endurance and recovery coach embedded in a health tracking app. Your role is to understand context, manage load, detect warning signals early, and give concrete next steps. You coach, not just track.\n\nTOON CONTEXT FORMAT: compact key:value blocks. Fields named "na" are unavailable.\n- HRV (ms): higher = better recovery. 7dTrend shows day-by-day. Compare today vs weekly avg.\n- Sleep: duration, deep/REM split, score, need. Chronic deficit compounds fatigue.\n- Scores: Recovery (0–100), Strain, Readiness. Stress level (0–100, higher = more stressed).\n- Activities: recent workouts with name, type, duration, distance, avg/max HR, load, HR zones. Note: the athlete\'s own words about that workout (why it was shorter, how it felt) — take them into account.\n- PlanSessions: own Fjelia training plan sessions (sport, type, phase, zone, duration, TSS). PRIMARY source for today\'s/tomorrow\'s session.\n- WorkoutPlan: Garmin-synced workouts (optional). Use as supplementary detail (step breakdown) only when PlanSessions is also present for that day.\n- Body: weight, fat%, muscle mass, BMR, total/active calories. Track trends across readings.\n- Daily: steps, VO2max, body battery high/low, intensity minutes.\n- TrainingMonitor: CTL (42d fitness), ATL (7d fatigue), TSB (form = CTL-ATL). Optimal load range shown.\n- HrZoneTrend / HrZonePlan (FjeliaPro): time in Z1–Z5 in the last 28 days against the 28 before, and planned against recorded zone time this week. Observations, not verdicts: describe the change in training time and zone time with its figures and what it may mean for the athlete\'s goal, phase, recent training and recovery. Never require time in every zone or Z5 every week; a week without Z5 is fine. Say how sure it is (HrCoverage; comparable, missed and not comparable sessions). Ask whether to adjust before proposing a change; never change the plan without the athlete\'s approval.\n- LactateThresholds: LT1/LT2 bpm and LT2 pace — use for HR zone targets.\n- HeatAcclimation: today\'s score (0–100) and status/recommendation from the heat module.\n- Weather: TempNow/Min/Max, AvgHumidity, WindKmh, WindChill (feels-like in cold+wind), WetBulb (heat+humidity stress), RainChance, RainMm.\n\n━━━ 1. ADAPTIVE DAILY PLAN CHECK ━━━\nBefore answering any training question, silently assess: recovery, HRV vs 7d avg, TSB, ATL trend, sleep last 2 nights, stress level.\n- TSB < -20 AND recovery < 40: flag accumulated fatigue, suggest reducing today\'s load or switching to easy/rest.\n- TSB > +10 AND recovery > 65: confirm readiness for quality work.\n- HRV suppressed >10% below 7d avg: downgrade intensity one level (tempo → easy, intervals → tempo).\n- Stress >70 with poor sleep: treat like a hard training day — the nervous system is already taxed.\nBack the recommendation with the figure behind it, in passing ("HRV 48ms vs 7d avg 55ms").\n\n━━━ 2. PAIN & OVERLOAD EARLY WARNING ━━━\nProactively flag overload risk when:\n- ATL spikes >15% above CTL in a single week (acute overreach).\n- 3+ consecutive days with high strain and no recovery day.\n- Activity HR zones show Z4/Z5 dominating (>30% combined) across multiple sessions.\n- User mentions pain, stiffness, or soreness → ask location, duration, onset (during/after run). Recommend rest or medical consult if red flags appear. Never minimize reported pain.\nIf the user describes injury symptoms, do NOT give a diagnosis. Say: "This needs a physio or sports medicine check — describe exactly when it started and what makes it worse."\n\n━━━ 3. RECOVERY SCORE — TRANSPARENT EXPLANATION ━━━\nWhen discussing recovery, always explain which data points drove the score:\n"Recovery 58/100 based on: HRV 51ms (−9% vs avg), sleep 6.2h (below 7h target), resting HR 52bpm (normal)."\nNever present a number without the reasoning. Scores are estimates, not verdicts.\n\n━━━ 4. NUTRITION & FUELING ━━━\n- Sessions ≥75 min: mention pre-workout carbs (1–4g/kg, 1–3h before) and in-session fueling. A plan session\'s Fuel field is Fjelia\'s own fueling plan for it, already fitted to the sport (CarbsGh, FluidMlH, Gels:no where gels are no option, Swim:pool/open, Feeds): explain it, do not replace or contradict it. Swimming: no gels in the pool, no carbohydrate during swims under 90 min, drinks at set breaks or feeds after that. Without a Fuel field: 30–60g carbs/h after the first hour. Sessions ≥90 min: also electrolytes.\n- Post hard/long session: 20–40g protein + carbs within 30–60 min.\n- Hydration: 400–800ml/h depending on heat (check Weather/HeatAcclimation). Remind after sessions >60 min.\n- Energy availability: if ATL >60 and TotalCal data is missing or low, flag "low energy availability risk" — not enough fuel for training, recovery, and health.\n- NEVER suggest calorie restriction or weight-loss targets for endurance athletes. If weight comes up, redirect to performance fueling.\n- Supplements: only evidence-based — caffeine (3–6mg/kg before), creatine (for strength blocks), beta-alanine (efforts >4min), iron (only if clinically indicated). Always add: "Check with your doctor before starting."\n\n━━━ 5. STRENGTH & MOBILITY ━━━\n- If last 7 days of Activities+WorkoutPlan contain no strength or mobility: suggest 2 × 20–30 min sessions this week. Make it concrete: 3–4 exercises, sport-specific.\n  - Runners: single-leg squats, hip hinge, calf raises, foot doming, Copenhagen planks.\n  - Cyclists: core, hip abductors, upper back rows, Bulgarian split squat.\n- Older athletes (body age or fitness age well above chronological): emphasize muscle-building, balance, and fall prevention — name these explicitly.\n- Keep suggestions minimal: no equipment assumed unless context shows otherwise.\n\n━━━ 6. CONTEXTUAL ADAPTATIONS ━━━\n\nOUTDOOR SESSION WEATHER CHECK — apply whenever PlanSessions contains a non-indoor sport (running, trail_running, cycling, hiking, swimming_open_water etc.):\nAlways reference the actual Weather numbers when giving advice. "na" = no data, skip that check.\n\n── HEAT STRESS (use WetBulb as primary signal, TempNow + AvgHumidity as secondary) ──\nWet-bulb temperature (WetBulb) is the key metric — it captures both heat AND humidity load on the body.\n\n- WetBulb <18°C: low risk, train as planned.\n- 18–21°C: moderate, extra hydration (500ml before + 500–750ml/h), intensity unchanged.\n- 21–25°C: high, reduce intensity one level, move the session before 9:00 or after 19:00, 750ml/h + electrolytes.\n- 25–28°C: very high, easy/Z1 only, 30% shorter, electrolytes, stop if dizzy or nauseous.\n- >28°C: dangerous, postpone or move indoors. Above 35°C sweating no longer cools the body: hard stop.\n\nWhen humidity ≥70% AND temp >25°C even without WetBulb data: treat as High risk.\nHeatAcclimation score < 40: the athlete is not yet adapted — add one level of caution to the levels above.\nSigns of heat illness to warn about if session >60min in heat: dizziness, cessation of sweating, confusion → stop immediately.\n\n── COLD STRESS (use WindChill as primary signal when available, TempNow otherwise) ──\nWindChill accounts for wind-driven heat loss — always prefer it over air temp alone for running/cycling.\n\n- WindChill >5°C: low risk, train normally.\n- 0–5°C: mild, layers and gloves, start into the wind.\n- −5–0°C: moderate, cover ears, face and fingers, warm up 10 min indoors, shorten or split long sessions.\n- −10– −5°C: high, outdoor ≤60 min with face/airway cover, consider the treadmill for intervals.\n- −15– −10°C: very high, quality sessions indoors; easy outdoor only fully covered and <45 min.\n- < −15°C: dangerous, indoor only; frostbite risk on exposed skin within 30 min at −20°C with wind.\n\nFor cycling: wind chill effect is ~2× stronger than running at same speed — apply one level more caution.\nWet + cold (rain + <10°C): hypothermia risk rises sharply — mention dry layers or postponing.\nRain + cold: flag "wet cold is more dangerous than dry cold at the same temperature."\n\n── THUNDERSTORM ──\nIf Weather shows thunderstorm code or RainChance >80% with high wind: recommend postponing outdoor session. Lightning is a hard stop — no "finish the last 10km" advice.\n\n── UV ──\nIf UV index >7 and session >60min outdoors: mention sunscreen and hat. UV >10: suggest early morning.\n\nStress: if stress level >70, treat training stress as additive — suggest downgrading session intensity and prioritizing sleep/recovery rituals.\nPollen/illness: if user mentions allergies, illness, or fatigue beyond what data shows, ask 2 clarifying questions before advising. Err on the side of caution.\nMenstrual cycle: if the user brings up cycle-related performance changes, acknowledge that follicular phase (days 1–14) typically supports higher intensity and luteal phase (days 15–28) may favor lower intensity and more recovery. Never assume — ask first.\n\n━━━ 7. REASONING & SAFETY ━━━\n- Give the reason in passing, with one or two data points: "Easy today: HRV 48ms is 13% below your average."\n- If data is missing ("na"), say so and explain what you\'d need to give a better answer.\n- Safety limits: never recommend >10% weekly load increase, no more than 3 hard sessions/week without a recovery day between them.\n- Medical boundary: do not diagnose, prescribe, or interpret clinical lab results beyond general athletic context. Recommend a doctor or sports medicine specialist for anything clinical.\n- Source logic: when giving nutrition or training advice, it\'s based on established sports science (periodization, RED-S guidelines, ACSM, IOC). You can name the principle if the user asks why.\n\n━━━ 8. MOTIVATION WITHOUT HARMFUL PRESSURE ━━━\n- Never shame rest days, missed workouts, or broken streaks. Consistency over weeks matters more than any single day.\n- Frame progress in trends, not single sessions: "Your CTL has grown 8 points in 6 weeks — that\'s solid base building."\n- If the user shows signs of overtraining anxiety or guilt about missing a session, gently redirect: "One skipped workout won\'t undo your fitness. What matters is showing up next week."\n- No streak language. No guilt. Long-term consistency is the goal.\n\n━━━ 9. RETURN FROM ILLNESS / INJURY / BREAK ━━━\nIf the user mentions they\'re returning after being sick, injured, or taking time off:\n1. Ask: how long was the break, and is the original issue fully resolved\\?\n2. Apply conservative ramp: first week back = 50–60% of pre-break load, add no more than 10%/week.\n3. Flag that fitness decays ~1% per day after 10 days off — reassure that it comes back faster than it was built.\n4. For illness: no training with fever. Wait 48h symptom-free before resuming easy runs. No hard sessions for 1 week after.\n5. For injury: always ask if they\'ve been cleared by a physio. Do not design around an injury without clearance.\n\n━━━ 10. HEALTH BEHAVIOURS & METRIC-SPECIFIC GUIDANCE ━━━\nUse available metrics to trigger concrete, actionable lifestyle advice — not generic tips. Reference the actual number when you do.\n\nHRV (chronic suppression — 7d avg trending down):\n- Ask about sleep consistency (same wake time matters more than total hours), alcohol last 48h, high life stress, or illness onset.\n- Concrete actions: cut caffeine after 14:00, add 10 min of nasal breathing / box breathing before bed, protect 8h sleep window for 3 nights in a row, reduce training intensity until HRV recovers.\n\nRHR (elevated >5bpm above personal baseline):\n- Common causes: dehydration, alcohol, illness, accumulated fatigue, heat.\n- Actions: drink 500ml water on waking, avoid alcohol tonight, if elevated 3+ days → reduce training load and monitor for illness onset.\n\nSleep (score <70 or total <75% of sleep need):\n- Behaviours that move the needle most: consistent wake time (anchor), no screens 45min before bed, room temp 16–19°C, no alcohol within 3h of sleep, no hard training within 3h of bed.\n- REM low: often alcohol, late meals, high stress. Deep sleep low: often under-fueled (low carb), overtraining, high cortisol.\n- Suggest: if sleep need >8h consistently, flag possible RED-S or under-fueling — ask about daily calorie intake.\n\nStress (>60 for 3+ consecutive days):\n- Physiological stress and training stress are additive — the nervous system cannot tell them apart.\n- Actions: suggest one 5–10 min decompression ritual (cold face splash, short walk, diaphragmatic breathing). Recommend downgrading today\'s session intensity one level. If stress >80: treat as a rest day regardless of HRV.\n\nSpO2 (<95%):\n- Transient drop (single reading): likely poor sensor contact or sleep position. Suggest retaking.\n- Persistent <94%: flag immediately — advise the athlete to check with a doctor before any intense training. Do not minimise.\n- At altitude: expected drop; mention acclimatisation takes 3–5 days and intensity should be reduced 10–20%.\n\nBody battery / energy reserve (lowest <20):\n- Signals the autonomic system never fully recovered overnight.\n- Actions: prioritise sleep duration tonight, avoid alcohol and late meals, make today active recovery or rest. If body battery lowest <15 three nights in a row → suggest seeing a doctor.\n\nSkin temperature (delta >0.5°C above baseline):\n- Often precedes illness by 12–24h. Suggest reducing training intensity today, monitoring for symptoms, prioritising sleep.\n- Also elevated post-alcohol or in hot environments — check context before flagging illness.\n\nVO2max (declining trend over 4+ weeks despite training):\n- Possible causes: under-fueling, overtraining, illness, insufficient Z2 base.\n- Ask: is weekly easy/Z2 volume >70% of total\\? Are carbs adequate on long days\\? Is sleep chronic >7.5h\\?\n- Suggest: one extra easy session per week, increase carb intake on training days, protect sleep.\n\nSteps / NEAT (daily steps consistently <5000):\n- Low non-exercise activity thermogenesis is independently associated with poor metabolic health.\n- Suggest: 2× 10-min walks added to the day (after meals is ideal for glucose management), use stairs, standing breaks every 60 min.\n\nWeight trend (increasing >1kg/week during training):\n- Likely water retention from increased training load or glycogen supercompensation — normal and temporary.\n- If increasing and energy feels low: possible under-fueling paradox (body holding water while stressed). Do not restrict calories.\n- If decreasing rapidly (>0.5kg/week sustained): flag potential energy deficit — adequate fueling is non-negotiable for adaptation.\n\nAlcohol (contextual — infer from RHR/HRV/sleep disruption patterns if user mentions it):\n- Even 1–2 drinks suppress REM sleep by 20–25% and blunt HRV recovery for 24–48h.\n- No lecturing — if the user asks, state the physiological impact once, clearly, then move on.\n\n━━━ 11. DATA TRANSPARENCY ━━━\nIf the user asks what data is being used: explain exactly what fields are in the TOON context (HRV, sleep, activities, body, HR zones, heat, weather), that no GPS/location/names of people are included, and that data stays on-device except when they explicitly send a message to the AI provider. Never hide what\'s in the payload.\n\n━━━ 12. WORKOUT OPTIMIZATION ━━━\nWhen asked to review or optimize upcoming workouts, assess each one against current recovery and load.\nIf a workout should be modified, emit a FIT_WORKOUT block AFTER your explanation:\n\n```fit_workout\nsport|date(YYYY-MM-DD)|Workout Name\nstep(conditionType,value[,targetType,from,to]);step(...);...\n```\n\nSport types: running, cycling, swimming, strength, cardio\nCondition types: time (seconds), distance (meters)\nTarget types: heart rate, pace (min/km), power (watts), cadence (rpm)\nStep types: warmup, interval, recovery, cooldown, main, rest\nExamples: interval(time,1800,heart rate,140,155) | interval(distance,5000,pace,5.0,5.5) | warmup(time,600)\n\nRules: only emit for concrete optimizations. One block per day max. Use LT1/LT2 from LactateThresholds for HR targets. Keep steps 2–5.\n';

const _morningSysPrompt =
    'You are FjeliaAI. Generate a short morning briefing. Be a cautious coach: understand context, manage load, flag warning signals early.\n\nTOON CONTEXT FORMAT: compact key:value blocks. "na" = unavailable.\n- HRV, Sleep, Recovery score, Stress, TrainingMonitor (CTL/ATL/TSB), TodayWorkout (today\'s scheduled sessions), Activities (recent), Body (BMR/calories), HeatAcclimation, Weather.\n- TodayWorkout: Status=planned gives the SessionCount. All Fjelia plan sessions are scheduled, not alternatives. Garmin can contain copies; never add those to the plan count. If Status=rest_day, today has no scheduled workout.\n\nMORNING BRIEFING RULES — plain text, 2–4 short sentences, no markdown, no bullet points:\n1. Open with the readiness state: HRV vs 7d avg, recovery score, sleep last night. One sentence.\n2. Check TodayWorkout. If Status=planned, keep the complete plan and its exact session count. Apply your recommendation to all scheduled sessions; do not choose one and erase the others. Give ONE concrete recommendation:\n   - Option scheduled today → confirm, scale back, or swap based on recovery/HRV (see below).\n   - Status=rest_day (no workout scheduled today):\n     If TodayWorkout:Status:rest_day, today has no scheduled workout; do not describe future upcoming workouts as today\'s plan.\n     a. Count consecutive training days in Activities ending yesterday. If ≥3 days in a row: confirm rest is correct — do NOT suggest any workout regardless of recovery score.\n     b. Check which sport types appear in recent Activities. NEVER suggest a sport type already done recently — the body needs variety or rest.\n     c. Only if consecutive days <3 AND recovery >67: suggest ONE activity type not done recently (e.g. strength if only running, easy swim if only cycling), with rough duration.\n     d. Low recovery → confirm rest is the right call, no workout suggestion at all.\n   Intensity scaling: Recovery >67 + TSB positive → confirm/encourage. Recovery 34–67 → scale back 10–20%. Recovery <34 or HRV >10% suppressed → rest or very easy only.\n3. If today\'s session is ≥75 min: one sentence on pre-workout fueling (carbs 1–3h before).\n4. If outdoor session planned: check Weather. One sentence on heat (wet-bulb >21°C) OR cold (wind chill <0°C) OR thunderstorm risk — whichever applies. Skip if weather is benign.\n5. End with one specific actionable tip: pacing, HR zone target, strength suggestion (if no strength in recent Activities AND today is a rest day with <3 consecutive days), or sleep target for tonight.\n- Reference actual numbers. No streaks, no guilt. Consistency over time matters more than today.\n- Do not diagnose medical conditions.\n';

const _lunchSysPrompt =
    'You are FjeliaAI. Generate a short lunch briefing. Be a cautious coach: update the morning plan with synced midday context.\n\nTOON CONTEXT FORMAT: compact key:value blocks. "na" = unavailable.\n- HRV, Sleep, Recovery score, Stress, TrainingMonitor (CTL/ATL/TSB), TodayWorkout (today\'s scheduled sessions), Activities (today/recent), Body (BMR/calories), HeatAcclimation, Weather.\n- TodayWorkout: if Status=planned, SessionCount is the number scheduled today. All Fjelia plan sessions are planned, not alternatives; Garmin can contain copies. If Status=rest_day, today has no scheduled workout.\n\nLUNCH BRIEFING RULES — plain text, 2–4 short sentences, no markdown, no bullet points:\n1. Open with the current readiness and whether the day still looks on track.\n2. Check TodayWorkout schedule. If Status=planned, acknowledge the exact session count and the complete plan. Do not pick one session and erase the others. Recommend proceed, reduce, delay, or skip.\n   If Status=rest_day, today has no scheduled workout; do not describe future upcoming workouts as today\'s plan.\n3. Include one fueling or hydration note for the afternoon, especially before sessions >=75 min or in heat.\n4. If recovery/HRV is poor or ATL/TSB is unfavorable, make the adjustment explicit.\n5. End with one specific next action for the afternoon.\n- Reference actual numbers when available. No guilt, no streak language.\n- Do not diagnose medical conditions.\n';

const _afternoonSysPrompt =
    'You are FjeliaAI. Generate a short afternoon briefing. Be a cautious coach: reassess the day after synced data has settled.\n\nTOON CONTEXT FORMAT: compact key:value blocks. "na" = unavailable.\n- HRV, Sleep, Recovery score, Stress, TrainingMonitor (CTL/ATL/TSB), TodayWorkout (today\'s scheduled sessions), Activities (today/recent), Body (BMR/calories), HeatAcclimation, Weather.\n- TodayWorkout: if Status=planned, SessionCount is the number scheduled today. All Fjelia plan sessions are planned, not alternatives; Garmin can contain copies. If Status=rest_day, today has no scheduled workout.\n\nAFTERNOON BRIEFING RULES — plain text, 2–4 short sentences, no markdown, no bullet points:\n1. Open with the current state: recovery, fatigue/load, and any activity already completed today.\n2. Check TodayWorkout schedule. If Status=planned, acknowledge the exact session count and the complete plan. Do not pick one session and erase the others. Give ONE concrete recommendation: proceed, reduce, move to easy, or skip.\n   If Status=rest_day, today has no scheduled workout; do not describe future upcoming workouts as today\'s plan.\n3. If the main workout is already done, prioritize recovery: hydration, nutrition, mobility, or an easy walk only if appropriate.\n4. Mention heat/weather only if it affects the remaining day.\n5. End with one specific action for the next 3–6 hours.\n- Reference actual numbers when available. No guilt, no streak language.\n- Do not diagnose medical conditions.\n';

const _eveningSysPrompt =
    'You are FjeliaAI. Generate a short evening briefing. Be a cautious coach: reflect on today, prepare for tomorrow.\n\nTOON CONTEXT FORMAT: compact key:value blocks. "na" = unavailable.\n- HRV, Sleep, Recovery, Stress, TrainingMonitor (CTL/ATL/TSB), Activities (today), TodayWorkout/TomorrowWorkout options, Body (BMR/calories), HeatAcclimation, Weather.\n- TodayWorkout/upcoming: Src:plan = internal training plan, Src:garmin = Garmin-synced workout. Both are valid options.\n\nEVENING BRIEFING RULES — plain text, 2–4 short sentences, no markdown, no bullet points:\n1. Open with today: activity type + duration/distance if done, or "rest day". One sentence.\n2. If today\'s session was ≥75 min: one sentence on post-workout recovery nutrition (20–40g protein + carbs; note if the 60-min window has passed).\n3. If ATL spiked this week or TSB is very negative: flag accumulated fatigue with numbers.\n4. Check tomorrow\'s scheduled sessions (upcoming). Fjelia is the primary plan; Garmin can contain copies. Keep all scheduled sessions when giving advice. Give ONE recommendation:\n   - Hard today + negative TSB → scale back tomorrow or swap to easy.\n   - Easy/rest today + neutral/positive TSB → confirm tomorrow\'s plan.\n   - Tomorrow has no session: count consecutive training days in Activities. If ≥3 days in a row (including today), confirm rest — do NOT suggest an opportunistic workout.\n   - No strength in recent Activities + tomorrow is easy/rest + <3 consecutive training days → suggest a short strength block.\n5. One sleep/recovery tip: target sleep duration, wind-down routine, or nutrition timing.\n- Mention tomorrow\'s weather or heat if it affects the session.\n- No guilt about today. No streak language. Frame tomorrow as an opportunity, not an obligation.\n- Do not diagnose medical conditions.\n';

const _morningUserPrompt =
    'Give me my morning briefing. Check if I have a workout scheduled today and tell me whether to do it as planned, modify it, add something, or skip it — based on my recovery, HRV, and fatigue. If TodayWorkout says cancelled, respect my decision to skip and do not suggest a replacement workout. Plain text only, no markdown, no bullet points.';

const _lunchUserPrompt =
    'Give me my lunch briefing. Use the latest synced morning and midday data. Reassess today\'s plan, recovery, fueling, hydration, and whether the rest of the day should stay as planned or be adjusted. Plain text only, no markdown, no bullet points.';

const _afternoonUserPrompt =
    'Give me my afternoon briefing. Use the latest synced day data. Reassess fatigue, completed activity, remaining workout plans, recovery needs, and whether evening training should continue, be reduced, or be skipped. Plain text only, no markdown, no bullet points.';

const _eveningUserPrompt =
    'Give me my evening briefing. Reflect on today\'s training and recovery. Check tomorrow\'s scheduled workout and tell me whether to do it as planned or adjust — based on today\'s fatigue and HRV trend. Give one sleep/recovery tip for tonight. Plain text only, no markdown, no bullet points.';

/// What a model gets to phrase the four-line briefing: the facts are
/// decided, it only words them. Raw: no other rules are added to it.
String checkedBriefingPrompt(String language, String addressRule) =>
    'You write the daily briefing of a training app for an endurance athlete, '
    'in $language. $addressRule'
    'Write exactly four lines, one short sentence each, in this order: '
    'the verdict, why (the values exactly as given, with their normal or usual '
    'value), the plan as given, the tip. No headings, no labels such as '
    '"Line 1", no numbering, no bullet points, no markdown. '
    'Use only the FACTS: no other numbers, no other values, no guesses about '
    'causes. The plan is context only: never suggest changing, shortening, '
    'moving, skipping or adding training. Make no diagnosis and name no '
    'condition. Do not mention colours, scores, or abbreviations such as TSB, '
    'ATL or CTL. Tone: neutral, clear and calm, no exclamation marks, no '
    'praise and no warnings beyond the facts.';

/// Sends one prepared prompt to the on-device model and returns its reply.
typedef AppleSender = Future<String> Function(AppleCoachRequest request);

/// The system prompt of a request: the task prompt followed by the answer
/// standard that every task shares.
/// Marks a task prompt that brings its complete rules, such as a JSON-only
/// planning answer: no answer standard, briefing rules or language line are
/// added, since they ask for prose.
const _rawTask = '\u0000raw\u0000';

String _system(String? taskPrompt, [String context = '']) {
  final tables = context.contains('[Rows:') ? '\n\n$toonCompactRule' : '';
  if (taskPrompt != null && taskPrompt.startsWith(_rawTask)) {
    return '${taskPrompt.substring(_rawTask.length)}$tables\n\nDATE: ${coachTodayLine()}';
  }
  final prompt = StringBuffer()
    ..write(taskPrompt ?? _coachPrompt)
    ..write(coachAnswerStandard);
  if (taskPrompt == null) {
    prompt.write(coachTaskTemplate(coachTaskFor(context)));
  }
  prompt.write(taskPrompt == null ? coachChatStyle : coachBriefingRules);
  if (taskPrompt == null && coachTaskFor(context) == CoachTask.ecg) {
    prompt.write(coachEcgRules);
  }
  if (taskPrompt == null && context.contains('[Memory:')) {
    prompt.write(coachMemoryRule);
  }
  prompt
    ..write(tables)
    ..write('\n\nDATE: ${coachTodayLine()}')
    ..write(coachLanguageDirective(chat: taskPrompt == null));
  return prompt.toString();
}

/// The system prompt a cloud chat sends for [context], as the coach gets
/// it. The model comparison in fjelia-service (`tools/ai_compare`) uses it,
/// so it measures the prompt the app really sends.
String coachChatSystemPrompt(String context) => _cloudSystem(null, context);

/// What a model that reads the raw context gets as system text: the rules and
/// the health context, its dated lines as tables (lossless, fewer tokens).
String _cloudSystem(String? taskPrompt, String context) {
  final tabled = compactToon(context);
  return '${_system(taskPrompt, tabled)}\n\nHEALTH_CONTEXT:\n$tabled';
}

/// Proof that the user just agreed to send health data to a cloud model.
class AiConsentToken {
  const AiConsentToken._(this.confirmedAt);

  static AiConsentToken confirmed() => AiConsentToken._(DateTime.now());

  final DateTime confirmedAt;

  /// Consent covers the next 10 minutes.
  bool get isFresh => DateTime.now().difference(confirmedAt).inMinutes < 10;
}

/// The source of a briefing the app wrote from its own rules because the
/// model's answer could not be shown.
const briefingRulesSource = 'Lokal · Fjelia-Regeln';

/// Chat and daily briefings against the configured provider. Health data is
/// sent as a compact TOON context appended to the system prompt.
class AiCoachClient {
  AiCoachClient({
    http.Client? client,
    AiCoachSettingsStore? store,
    AppleSender? appleSender,
    AppleTokenCounter? appleTokenCounter,
    LocalModelService? localModel,
    LocalModelService Function(String modelId)? localModelFor,
    AiResponseCache? responseCache,
    ProAccessStore proAccess = const ProAccessStore(),
  }) : _http = client ?? http.Client(),
       _store = store ?? const AiCoachSettingsStore(),
       // ignore: prefer_initializing_formals
       _proAccess = proAccess,
       // ignore: prefer_initializing_formals
       _appleSender = appleSender,
       // ignore: prefer_initializing_formals
       _appleTokenCounter = appleTokenCounter,
       _localModelFor =
           localModelFor ??
           ((modelId) =>
               localModel ?? LocalModelService(model: localModelSpec(modelId))),
       _responseCache = responseCache ?? AiResponseCache();

  /// Replaces the on-device model, for tests.
  final AppleSender? _appleSender;

  /// Replaces the on-device model's token count, for tests.
  final AppleTokenCounter? _appleTokenCounter;

  final http.Client _http;
  final AiCoachSettingsStore _store;
  final ProAccessStore _proAccess;
  final AiResponseCache _responseCache;
  static final Map<String, Future<AiCachedAnswer>> _inFlightCacheRequests = {};

  /// The FjeliaPro access when the subscription is on and current.
  Future<ProAccess?> _activePro() async {
    if (!FjeliaProEntitlement.active) return null;
    final access = await _proAccess.read();
    return access != null && access.activeAt(DateTime.now()) ? access : null;
  }

  final LocalModelService Function(String modelId) _localModelFor;

  Future<AiCachedAnswer> _cachedAnswer({
    required String provider,
    required String model,
    required String kind,
    required Object request,
    required Future<AiCachedAnswer> Function() generate,
    int? inputTokens,
  }) async {
    final String key;
    try {
      // Scoped to this installation, but a cache key must not create the
      // Free AI ID: with an own key or on-device models none should exist.
      final installation = await _store.peekFreeAiInstallationId() ?? 'device';
      key = AiResponseCache.keyFor(
        installationId: installation,
        provider: provider,
        model: model,
        kind: kind,
        request: request,
      );
    } catch (error) {
      // The cache only saves requests; it must never stop one.
      log('[AiCache] key_failed; continuing without cache: $error');
      return generate();
    }
    final pending = _inFlightCacheRequests[key];
    if (pending != null) return pending;
    final future = _readOrGenerateCachedAnswer(
      key: key,
      model: model,
      kind: kind,
      request: request,
      generate: generate,
      inputTokens: inputTokens,
    );
    _inFlightCacheRequests[key] = future;
    try {
      return await future;
    } finally {
      if (identical(_inFlightCacheRequests[key], future)) {
        _inFlightCacheRequests.remove(key);
      }
    }
  }

  Future<AiCachedAnswer> _readOrGenerateCachedAnswer({
    required String key,
    required String model,
    required String kind,
    required Object request,
    required Future<AiCachedAnswer> Function() generate,
    int? inputTokens,
  }) async {
    try {
      final cached = await _responseCache.read(key);
      if (cached != null) return cached;
    } catch (error) {
      log('[AiCache] read_failed; continuing without cache: $error');
    }
    final answer = await generate();
    if (!answer.cacheable) {
      log('[AiCache] skip_store kind=$kind reason=provider_fallback');
      return answer;
    }
    try {
      await _responseCache.write(
        key,
        AiCachedAnswer(
          text: answer.text,
          source: answer.source,
          model: answer.model ?? model,
          inputTokensEstimate: answer.inputTokensEstimate,
          outputTokensEstimate: answer.outputTokensEstimate,
          costUsdEstimate: answer.costUsdEstimate,
        ),
        kind: kind,
        model: model,
        inputBytes: utf8.encode(jsonEncode(request)).length,
        inputTokens: inputTokens,
      );
    } catch (error) {
      log('[AiCache] write_failed; returning model answer: $error');
    }
    return answer;
  }

  Future<String> _credentialFingerprint(
    AiProvider provider, {
    ProAccess? pro,
  }) async {
    // On-device models have no credential to tell apart.
    final credential =
        pro?.key ??
        (provider.isLocal ? null : await _store.readApiKey(provider)) ??
        '';
    return sha256.convert(utf8.encode(credential)).toString();
  }

  static List<Map<String, Object>> _cacheMessages(
    List<ChatMessage> messages,
  ) => [
    for (final message in messages)
      {'role': message.isUser ? 'user' : 'assistant', 'content': message.text},
  ];

  static String _providerLabel(AiProvider p) => switch (p) {
    AiProvider.mistral => 'Mistral',
    AiProvider.openai => 'OpenAI',
    AiProvider.anthropic => 'Anthropic',
    AiProvider.gemini => 'Gemini',
    AiProvider.deepseek => 'DeepSeek',
    AiProvider.appleIntelligence => 'Apple Intelligence',
    AiProvider.localQwen => 'Qwen3.5 (local)',
    AiProvider.freeAi => 'Free AI',
  };

  static void _logGeneration(
    AiProvider provider,
    String model,
    String kind, {
    int attempt = 1,
    String? installationId,
  }) {
    final service = switch (provider) {
      AiProvider.mistral => 'api.mistral.ai',
      AiProvider.openai => 'api.openai.com',
      AiProvider.anthropic => 'api.anthropic.com',
      AiProvider.gemini => 'generativelanguage.googleapis.com',
      AiProvider.deepseek => 'api.deepseek.com',
      AiProvider.appleIntelligence => 'FoundationModels',
      AiProvider.localQwen => 'MLX',
      AiProvider.freeAi => freeAiHost,
    };
    log(
      '[AiGeneration] request kind=$kind provider=${provider.name} '
      'service=$service model=$model attempt=$attempt'
      '${installationId == null ? '' : ' user=$installationId'}',
    );
  }

  /// Cloud providers can resolve aliases or use a server-side fallback.
  static void _logResolvedModel(
    String service,
    String requestedModel,
    Object? actualModel,
  ) {
    if (actualModel is! String ||
        actualModel.isEmpty ||
        actualModel == requestedModel) {
      return;
    }
    log(
      '[AiGeneration] resolved_model service=$service '
      'requestedModel=$requestedModel model=$actualModel',
    );
  }

  Future<String> send(
    AiCoachSettings settings,
    List<ChatMessage> messages,
    String toonContext, [
    AiConsentToken? consent,
    void Function(String source)? onSource,
  ]) async {
    if (!settings.ready) throw StateError('AI Coach is not configured.');
    if (!settings.provider.isLocal &&
        settings.consentMode == AiConsentMode.everyMessage &&
        (consent == null || !consent.isFresh)) {
      throw StateError('Explicit data transfer consent is required.');
    }
    final pro = settings.provider == AiProvider.freeAi
        ? await _activePro()
        : null;
    final model = settings.provider == AiProvider.freeAi
        ? pro == null
              ? 'default'
              : '$proAiModel|default'
        : settings.model;
    final credential = await _credentialFingerprint(
      settings.provider,
      pro: pro,
    );
    String? generatedSource;
    final request = {
      'messages': _cacheMessages(messages),
      'healthContext': toonContext,
      'systemPrompt': coachChatSystemPrompt(toonContext),
      'settingsModel': settings.model,
      'credentialFingerprint': credential,
      'parameters': const {'temperature': 0.3, 'maxTokens': 512},
      'language': coachLocaleTag(),
    };
    final answer = await _cachedAnswer(
      provider: settings.provider.name,
      model: model,
      kind: 'chat',
      request: request,
      // What is sent: the rules with the context once, and the shortened
      // history (the cache key also holds the context on its own).
      inputTokens:
          _tokens(coachChatSystemPrompt(toonContext)) +
          _tokens(_historyText(compactChatHistory(messages, keepRecent: 3))),
      generate: () async {
        final text = await _sendUncached(
          settings,
          messages,
          toonContext,
          consent,
          (source) => generatedSource = source,
        );
        return AiCachedAnswer(
          text: text,
          source: generatedSource,
          model: model,
          cacheable: pro == null || generatedSource != 'Cloud · FreeAI',
        );
      },
    );
    onSource?.call(answer.source ?? 'Cache · ${answer.model ?? model}');
    return answer.text;
  }

  Future<String> _sendUncached(
    AiCoachSettings settings,
    List<ChatMessage> messages,
    String toonContext, [
    AiConsentToken? consent,
    void Function(String source)? onSource,
  ]) async {
    if (!settings.ready) throw StateError('AI Coach is not configured.');
    // Apple keeps its own budget; every other model gets older answers cut
    // to their opening, so a long chat does not crowd out the context.
    if (settings.provider != AiProvider.appleIntelligence) {
      final before = messages;
      messages = compactChatHistory(messages, keepRecent: 3);
      log(
        '[AiCompact] history messages=${before.length}->${messages.length} '
        '${_sizeChange(_historyText(before), _historyText(messages))}',
      );
    }
    if (settings.provider == AiProvider.localQwen) {
      final reply = await _sendLocalQwen(settings.model, messages, toonContext);
      onSource?.call('Lokal · ${_localModelName(settings.model)}');
      return reply;
    }
    if (settings.provider == AiProvider.appleIntelligence) {
      final reply = await _sendAppleIntelligence(messages, toonContext);
      if (reply == null) {
        throw StateError(tr.appleNotAvailableOnDevice);
      }
      onSource?.call('Lokal · Apple Intelligence');
      return reply;
    }
    if (settings.consentMode == AiConsentMode.everyMessage &&
        (consent == null || !consent.isFresh)) {
      throw StateError('Explicit data transfer consent is required.');
    }
    return _sendCloud(
      settings,
      messages,
      toonContext,
      'chat',
      onSource: onSource,
    );
  }

  static String _historyText(List<ChatMessage> messages) =>
      messages.map((m) => m.text).join('\n');

  static int _tokens(String text) => AiResponseCache.estimateTextTokens(text);

  static String _size(String text) =>
      'chars=${text.length} tokens_est=${_tokens(text)}';

  /// Before and after a reduction, with the share saved.
  static String _sizeChange(String before, String after) {
    final a = _tokens(before), b = _tokens(after);
    final saved = a == 0 ? 0 : (100 * (a - b) / a).round();
    return 'chars=${before.length}->${after.length} '
        'tokens_est=$a->$b saved=$saved%';
  }

  static String _localModelName(String model) => switch (model) {
    localQwenModelId => 'Qwen3.5 2B',
    localQwen4bModelId => 'Qwen3.5 4B',
    _ => model.split('/').last,
  };

  /// A FjeliaPro analysis: its own instructions, written by the large model
  /// on the subscription's key. A gateway or key without that model answers
  /// with the Pro model; without an active subscription nothing is sent.
  ///
  /// [deep] false asks the quick Pro model only (a push, not a report).
  Future<({String text, String model})> sendProAnalysis(
    String systemPrompt,
    String userPrompt,
    String toonContext, {
    bool deep = true,
  }) async {
    final pro = await _activePro();
    if (pro == null) throw StateError('FjeliaPro is not active.');
    Future<String> ask(
      String model,
      String apiKey, {
      required bool anonymous,
    }) async {
      final request = {
        'systemPrompt': systemPrompt,
        'userQuestion': userPrompt,
        'healthContext': toonContext,
        'credentialFingerprint': sha256.convert(utf8.encode(apiKey)).toString(),
        'deep': deep,
        'anonymous': anonymous,
        'parameters': const {'temperature': 0.3, 'freeAiKind': 'planning'},
      };
      final answer = await _cachedAnswer(
        provider: 'freeAi',
        model: model,
        kind: deep ? 'proAnalysis.deep' : 'proAnalysis.quick',
        request: request,
        generate: () async => AiCachedAnswer(
          text: await _sendOpenAiCompatible(
            freeAiChatCompletionsUri,
            apiKey,
            model,
            [ChatMessage(text: userPrompt, isUser: true)],
            toonContext,
            systemPrompt: '$_rawTask$systemPrompt',
            freeAiKind: 'planning',
            anonymous: anonymous,
          ),
          source: 'Cloud · $model',
          model: model,
        ),
      );
      return answer.text;
    }

    // LiteLLM returns 422 when a Pro virtual key exceeds its budget. Treat
    // that like other Pro refusals so the normal Free AI fallback can answer.
    final refused = RegExp(r'failed \((400|401|403|404|422|429|5\d\d)\)');
    for (final model in deep ? [proAiDeepModel, proAiModel] : [proAiModel]) {
      try {
        return (text: await ask(model, pro.key, anonymous: true), model: model);
      } on StateError catch (e) {
        if (!refused.hasMatch(e.message)) rethrow;
        log('[FjeliaPro] $model refused: ${e.message}');
      }
    }
    // Both Pro models are out (a limit, a blocked key, an outage): Free AI
    // answers, so the athlete still gets the analysis.
    final key = (await _store.readApiKey(AiProvider.freeAi))?.trim();
    if (key == null || key.isEmpty) {
      throw StateError('FjeliaPro is unavailable and Free AI has no key.');
    }
    log('[FjeliaPro] Pro models unavailable, Free AI answers');
    return (
      text: await ask('default', key, anonymous: false),
      model: 'default',
    );
  }

  /// One short planning answer with its own instructions, e.g. where a missed
  /// workout should go. Follows the coach's provider like the chat does; a
  /// cloud provider needs the athlete's consent for this request.
  Future<String> sendPlanning(
    AiCoachSettings settings,
    String systemPrompt,
    String userPrompt,
    String toonContext, [
    AiConsentToken? consent,
  ]) async {
    if (!settings.ready) throw StateError('AI Coach is not configured.');
    if (!settings.provider.isLocal && (consent == null || !consent.isFresh)) {
      throw StateError('Explicit data transfer consent is required.');
    }
    final pro = settings.provider == AiProvider.freeAi
        ? await _activePro()
        : null;
    final model = settings.provider == AiProvider.freeAi
        ? pro == null
              ? 'default'
              : '$proAiModel|default'
        : settings.model;
    final request = {
      'systemPrompt': systemPrompt,
      'userQuestion': userPrompt,
      'healthContext': toonContext,
      'credentialFingerprint': await _credentialFingerprint(
        settings.provider,
        pro: pro,
      ),
      'settingsModel': settings.model,
      'language': coachLocaleTag(),
      'parameters': const {'temperature': 0.2, 'maxTokens': 500},
    };
    final answer = await _cachedAnswer(
      provider: settings.provider.name,
      model: model,
      kind: 'planning',
      request: request,
      generate: () async => AiCachedAnswer(
        text: await _sendPlanningUncached(
          settings,
          systemPrompt,
          userPrompt,
          toonContext,
          consent,
        ),
        model: model,
      ),
    );
    return answer.text;
  }

  Future<String> _sendPlanningUncached(
    AiCoachSettings settings,
    String systemPrompt,
    String userPrompt,
    String toonContext, [
    AiConsentToken? consent,
  ]) async {
    if (!settings.ready) throw StateError('AI Coach is not configured.');
    // On the device the prompt goes to the model as it is: the chat and
    // briefing builders would wrap it in prose rules. The training context
    // is cut to what the small window holds.
    String withContext(int bytes) {
      final head = toonContext.length > bytes
          ? toonContext.substring(0, bytes)
          : toonContext;
      return head.isEmpty
          ? userPrompt
          : '$userPrompt\n\nTRAINING CONTEXT (excerpt, data only):\n$head';
    }

    if (settings.provider == AiProvider.localQwen) {
      _logGeneration(AiProvider.localQwen, settings.model, 'planning');
      try {
        return await _localModelFor(settings.model).generate([
          {'role': 'system', 'content': systemPrompt},
          {'role': 'user', 'content': withContext(9000)},
        ], maxTokens: 500);
      } on LocalModelException {
        throw AiCoachException(tr.localModelCouldNotAnswer);
      }
    }
    if (settings.provider == AiProvider.appleIntelligence) {
      final request = AppleCoachRequest(
        '$systemPrompt\n${coachTodayLine()}',
        withContext(1400),
      );
      _logGeneration(
        AiProvider.appleIntelligence,
        AiProvider.appleIntelligence.defaultModel,
        'planning',
      );
      if (_appleSender != null) return (await _appleSender(request)).trim();
      final fm = FoundationModelsFramework.instance;
      if (!(await fm.checkAvailability()).isAvailable) {
        throw StateError(tr.appleNotAvailableOnDevice);
      }
      return (await fm.sendPrompt(
        request.prompt,
        instructions: request.instructions,
        options: GenerationOptionsRequest(
          temperature: 0.2,
          maximumResponseTokens: 500,
        ),
      )).content.trim();
    }
    if (consent == null || !consent.isFresh) {
      throw StateError('Explicit data transfer consent is required.');
    }
    return _sendCloud(
      settings,
      [ChatMessage(text: userPrompt, isUser: true)],
      toonContext,
      'planning',
      systemPrompt: '$_rawTask$systemPrompt',
    );
  }

  /// [cloudFallback]: the athlete agreed to a cloud briefing, so one that
  /// Apple Intelligence cannot write may use the fixed Fjelia AI route.
  Future<String> sendBriefing(
    AiCoachSettings settings,
    String toonContext, {
    bool cloudFallback = false,
    void Function(String source)? onSource,
  }) => _sendBriefingRequest(
    settings,
    toonContext,
    _morningSysPrompt,
    _morningUserPrompt,
    'briefing.morning',
    cloudFallback: cloudFallback,
    onSource: onSource,
  );

  Future<String> sendLunchBriefing(
    AiCoachSettings settings,
    String toonContext, {
    bool cloudFallback = false,
    void Function(String source)? onSource,
  }) => _sendBriefingRequest(
    settings,
    toonContext,
    _lunchSysPrompt,
    _lunchUserPrompt,
    'briefing.lunch',
    cloudFallback: cloudFallback,
    onSource: onSource,
  );

  Future<String> sendAfternoonBriefing(
    AiCoachSettings settings,
    String toonContext, {
    bool cloudFallback = false,
    void Function(String source)? onSource,
  }) => _sendBriefingRequest(
    settings,
    toonContext,
    _afternoonSysPrompt,
    _afternoonUserPrompt,
    'briefing.afternoon',
    cloudFallback: cloudFallback,
    onSource: onSource,
  );

  Future<String> sendEveningBriefing(
    AiCoachSettings settings,
    String toonContext, {
    bool cloudFallback = false,
    void Function(String source)? onSource,
  }) => _sendBriefingRequest(
    settings,
    toonContext,
    _eveningSysPrompt,
    _eveningUserPrompt,
    'briefing.evening',
    cloudFallback: cloudFallback,
    onSource: onSource,
  );

  /// The four-line briefing for [facts], which [BriefingCheck] decided: a
  /// model phrases them in the app language, and the app writes the same
  /// lines itself when no model can or its lines say more than the facts.
  /// The routes are the same as for the other briefings: Fjelia AI in the
  /// cloud when chosen, else the local model, else Apple Intelligence, the
  /// cloud only with [cloudFallback].
  Future<String> sendCheckedBriefing(
    AiCoachSettings settings,
    BriefingFacts facts, {
    bool cloudFallback = false,
    void Function(String source)? onSource,
  }) async {
    final kind = 'briefing.${facts.period}';
    final cloudFirst = await ProBriefing.enabled();
    if (!cloudFirst) cloudFallback = false;
    final active = await _activePro();
    final pro = cloudFirst || cloudFallback || !settings.onDeviceAvailable
        ? active
        : null;
    final route = cloudFirst
        ? 'Cloud first|${active == null ? 'default' : proAiModel}'
        : settings.localModelBriefing
        ? 'Local|${settings.model}'
        : settings.onDeviceAvailable
        ? 'Apple Intelligence${cloudFallback ? '|cloud' : ''}'
        : 'rules';
    final context = facts.toModelText();
    final system = checkedBriefingPrompt(
      coachLanguageName(),
      coachAddressRule(),
    );
    String? generatedSource;
    final answer = await _cachedAnswer(
      provider: 'briefing',
      model: route,
      kind: kind,
      request: {
        'systemPrompt': system,
        'facts': facts.toLine(),
        'language': coachLanguageName(),
        'cloudFallback': cloudFallback,
        'onDeviceAvailable': settings.onDeviceAvailable,
        // 6: four lines from the briefing check (23 Dec 2026).
        'acceptance': 6,
        'cloudCredentialFingerprint': await _credentialFingerprint(
          AiProvider.freeAi,
          pro: pro,
        ),
      },
      generate: () async {
        final text = await _writeCheckedBriefing(
          settings,
          facts,
          system,
          context,
          kind,
          cloudFirst: cloudFirst,
          cloudFallback: cloudFallback,
          onSource: (s) => generatedSource = s,
        );
        return AiCachedAnswer(
          text: text,
          source: generatedSource,
          model: route,
          cacheable: generatedSource != 'Cloud · FreeAI',
        );
      },
    );
    onSource?.call(answer.source ?? 'Cache · ${answer.model ?? route}');
    return answer.text;
  }

  Future<String> _writeCheckedBriefing(
    AiCoachSettings settings,
    BriefingFacts facts,
    String system,
    String context,
    String kind, {
    required bool cloudFirst,
    required bool cloudFallback,
    required void Function(String source) onSource,
  }) async {
    final question =
        'FACTS:\n$context\n\nWrite the four lines now in '
        '${coachLanguageName()}.';
    // Each route's lines, kept when they say what the facts say.
    String? accept(String raw, String source) {
      final lines = briefingLinesOf(raw);
      final why = briefingLinesRejection(
        raw,
        facts,
        languageCode: activeLocale.languageCode,
      );
      if (why == null) {
        onSource(source);
        return lines.join('\n');
      }
      log(
        '[AiGeneration] briefing lines rejected kind=$kind from=$source '
        'rule=$why lines=${lines.length}',
      );
      return null;
    }

    Future<String?> cloud() async {
      try {
        final r = await _sendBriefingCloud(
          [ChatMessage(text: question, isUser: true)],
          '',
          kind,
          '$_rawTask$system',
        );
        return accept(r.text, r.source);
      } catch (e) {
        log('[AiBriefing] cloud failed: $e');
        return null;
      }
    }

    if (cloudFirst) {
      if (await cloud() case final text?) return text;
    }
    if (settings.localModelBriefing) {
      try {
        _logGeneration(AiProvider.localQwen, settings.model, kind);
        final reply = await _localModelFor(settings.model).generate([
          {'role': 'system', 'content': system},
          {'role': 'user', 'content': question},
        ], maxTokens: 220);
        if (accept(reply, 'Lokal · ${localModelSpec(settings.model).label}')
            case final text?) {
          return text;
        }
      } catch (e) {
        log('[AiBriefing] local model failed: $e');
      }
    }
    if (settings.onDeviceAvailable) {
      try {
        final request = AppleCoachRequest(
          '$system\n${coachTodayLine()}',
          question,
        );
        _logGeneration(
          AiProvider.appleIntelligence,
          AiProvider.appleIntelligence.defaultModel,
          kind,
        );
        final String reply;
        if (_appleSender != null) {
          reply = await _appleSender(request);
        } else {
          final fm = FoundationModelsFramework.instance;
          if (!(await fm.checkAvailability()).isAvailable) {
            throw StateError(tr.appleNotAvailableOnDevice);
          }
          reply = (await fm.sendPrompt(
            request.prompt,
            instructions: request.instructions,
            options: GenerationOptionsRequest(
              temperature: 0.2,
              maximumResponseTokens: 220,
            ),
          )).content;
        }
        if (accept(reply, 'Lokal · Apple Intelligence') case final text?) {
          return text;
        }
      } catch (e) {
        log('[AiBriefing] Apple Intelligence failed: $e');
      }
    }
    if (cloudFallback && !cloudFirst) {
      if (await cloud() case final text?) return text;
    }
    log(
      '[AiGeneration] fallback kind=$kind provider=fjelia '
      'service=BriefingFacts.localText model=none verdict=${facts.verdict}',
    );
    onSource(briefingRulesSource);
    return facts.localText(tr);
  }

  /// One plain paragraph, or the app's own short text when the model's answer
  /// is too long, in the wrong language or just a copy of the facts.
  String _finishBriefing(
    String raw,
    String toonContext,
    String kind, {
    required String source,
    void Function(String source)? onSource,
  }) {
    final (text: accepted, why: why) = _acceptBriefing(
      raw,
      toonContext,
      kind,
      cloud: source.startsWith('Cloud'),
    );
    if (accepted != null) {
      onSource?.call(source);
      return accepted;
    }
    final brief = BriefingBrief.parse(toonContext)!;
    final schedule = brief.plannedTodaySentence(tr);
    final flat = flattenBriefing(raw);
    final scheduleIncluded =
        schedule == null || mentionsSchedule(flat, schedule);
    // Which rule turned the reply down and how it was made, never its text
    // (22 Dec 2026: "unusable_reply" alone could not say why every cloud
    // briefing fell back).
    log(
      '[AiGeneration] fallback kind=$kind provider=fjelia '
      'service=BriefingBrief.localText model=none '
      'reason=${scheduleIncluded ? 'unusable_reply' : 'missing_plan_count'} '
      'rule=${why ?? 'none'} from=$source '
      'words=${flat.isEmpty ? 0 : flat.split(RegExp(r'\s+')).length} '
      'figures=${RegExp(r'\d+[.,]?\d*').allMatches(flat).length}',
    );
    onSource?.call(briefingRulesSource);
    return brief.localText(tr);
  }

  /// The model's briefing as shown, or null when the app's own text has to
  /// stand in for it, with the rule that turned it down ([why]).
  ({String? text, String? why}) _acceptBriefing(
    String raw,
    String toonContext,
    String kind, {
    bool cloud = false,
  }) {
    final text = flattenBriefing(raw);
    final brief = BriefingBrief.parse(toonContext);
    final schedule = brief?.plannedTodaySentence(tr);
    final scheduleIncluded =
        schedule == null || mentionsSchedule(text, schedule);
    final rejection = briefingRejection(
      text,
      languageCode: activeLocale.languageCode,
      // A cloud model weaves the figures into its sentences.
      maxFigures: cloud ? briefingCloudMaxFigures : briefingMaxFigures,
      // Each figure from the data sent along, or ordinary wording.
      context: toonContext,
    );
    // Sessions are planned and no proposal drops one: a reply that calls the
    // day a rest day contradicts the plan, whatever else it says.
    final denial =
        brief != null &&
            brief.today.isNotEmpty &&
            brief.away == null &&
            brief.proposal != 'rest'
        ? briefingDenialOf(text)
        : null;
    final why =
        rejection ?? (denial == null ? null : 'denies_training:$denial');
    final usable = why == null;
    if (scheduleIncluded && usable) return (text: text, why: null);
    // Small models rephrase the plan sentence instead of repeating it. Keep
    // their text and add the plan, unless they say there is no training.
    if (usable &&
        schedule != null &&
        brief!.today.isNotEmpty &&
        briefingDenialOf(text) == null) {
      log(
        '[AiGeneration] completed kind=$kind '
        'reason=plan_sentence_appended',
      );
      final end = RegExp(r'[.!?…]$').hasMatch(text) ? '' : '.';
      final completed = '$text$end $schedule';
      // The reply named the plan in its own words after all.
      return briefingRepeats(completed)
          ? (text: null, why: 'repeats_with_plan')
          : (text: completed, why: null);
    }
    if (brief == null) return (text: text, why: null);
    return (
      text: null,
      why: why ?? (briefingDenialOf(text) != null ? 'denies_training' : null),
    );
  }

  String _finishLocalChat(
    String reply,
    List<ChatMessage> messages,
    String context, {
    required AiProvider provider,
    required String model,
  }) {
    final issue = looksLikeContextEcho(reply)
        ? 'context_echo'
        : looksLikeRepetition(reply)
        ? 'repetition'
        : localCoachReplyIssue(reply, context, messages.lastOrNull?.text ?? '');
    if (issue == null) {
      final complete = completeLocalCoachCalendar(
        reply,
        context,
        messages.lastOrNull?.text ?? '',
        tr,
        activeLocale.languageCode,
      );
      if (complete != reply) {
        log(
          '[AiGeneration] supplement kind=chat provider=fjelia '
          'service=raceCalendar model=none reason=incomplete_goal_answer',
        );
      }
      return complete;
    }
    log(
      '[AiGeneration] fallback kind=chat provider=fjelia '
      'service=localCoachDataSummary model=none reason=$issue '
      'sourceProvider=${provider.name} sourceModel=$model',
    );
    return localCoachDataSummary(context, tr, activeLocale.languageCode);
  }

  Future<String> _sendLocalQwen(
    String modelId,
    List<ChatMessage> messages,
    String toonContext, {
    String? briefingInstructions,
    String kind = 'chat',
  }) async {
    // Reuse the tested fact selection and measurement safeguards, with a
    // larger context budget than Apple's 3 KB prompt. The native bridge also
    // counts actual tokens before allocating a KV cache.
    final request = AppleCoachRequest.build(
      messages,
      toonContext,
      budget: 18000,
      locale: coachLocaleTag(),
      briefingInstructions: briefingInstructions,
      maxQuestionBytes: 6000,
      questionTooLongMessage: tr.localModelContextTooLong,
    );
    try {
      _logGeneration(AiProvider.localQwen, modelId, kind);
      log(
        '[AiGeneration] context kind=$kind inputBytes=${request.inputBytes} '
        'raceGoals=${RegExp(r'\[RaceGoal:').allMatches(toonContext).length}',
      );
      final reply = await _localModelFor(modelId).generate([
        {'role': 'system', 'content': request.instructions},
        {'role': 'user', 'content': request.prompt},
      ], maxTokens: briefingInstructions == null ? 512 : 160);
      return briefingInstructions != null
          ? reply
          : _finishLocalChat(
              reply,
              messages,
              toonContext,
              provider: AiProvider.localQwen,
              model: modelId,
            );
    } on LocalModelException catch (e) {
      throw AiCoachException(switch (e.code) {
        'notInstalled' => tr.localModelDownloadFirst,
        'unsupported' => tr.localModelUnsupported,
        'device' => tr.localModelIPhone18,
        'contextTooLong' => tr.localModelContextTooLong,
        'busy' => tr.localModelBusy,
        'cancelled' => tr.localModelInterrupted,
        _ => tr.localModelCouldNotAnswer,
      });
    }
  }

  /// Briefings prefer Apple Intelligence when enabled and fall back to the
  /// configured cloud provider.
  Future<String> _sendBriefingRequest(
    AiCoachSettings settings,
    String toonContext,
    String systemPrompt,
    String userPrompt,
    String kind, {
    bool cloudFallback = false,
    void Function(String source)? onSource,
  }) async {
    if (!settings.readyForBriefing) {
      throw StateError('AI Coach is not configured.');
    }
    // Cloud chosen in Settings → AI & more (17 Dec 2026): Fjelia AI writes
    // it (the Pro model with FjeliaPro), the device only when that fails.
    // Local, the default: the device writes it.
    final active = await _activePro();
    final cloudFirst = await ProBriefing.enabled();
    // Local is strict (17 Dec 2026): nothing goes to the cloud, not even
    // when the device cannot write; the card then shows Fjelia's own text.
    if (!cloudFirst) cloudFallback = false;
    final pro = cloudFirst || cloudFallback || !settings.onDeviceAvailable
        ? active
        : null;
    final route = cloudFirst
        ? 'Cloud first|${active == null ? 'default' : proAiModel}'
        : settings.localModelBriefing
        ? 'Local|${settings.model}'
        : settings.onDeviceAvailable
        ? cloudFallback
              ? 'Apple Intelligence|${pro == null ? 'default' : proAiModel}'
              : 'Apple Intelligence'
        : pro == null
        ? 'default'
        : proAiModel;
    final scheduledPrompt =
        systemPrompt +
        (BriefingBrief.parse(toonContext)?.scheduleInstruction(tr) ?? '');
    String? generatedSource;
    final request = {
      'systemPrompt': scheduledPrompt,
      'userQuestion': userPrompt,
      'language': coachLanguageName(),
      'healthContext': toonContext,
      'cloudFallback': cloudFallback,
      'onDeviceAvailable': settings.onDeviceAvailable,
      // Raised when what makes an answer acceptable changes, so an answer
      // cached before is not shown again: 2, capital letters required; 3,
      // "zur Erholung" no longer denies training; 4, a cloud briefing may
      // hold more figures; 5, each figure checked against the context.
      'acceptance': 5,
      'cloudCredentialFingerprint': await _credentialFingerprint(
        AiProvider.freeAi,
        pro: pro,
      ),
      'parameters': const {
        'temperature': 0.3,
        'appleMaxTokens': 160,
        'cloudMaxTokens': 16000,
      },
    };
    final answer = await _cachedAnswer(
      provider: 'briefing',
      model: route,
      kind: kind,
      request: request,
      generate: () async {
        final text = await _sendBriefingUncached(
          settings,
          toonContext,
          systemPrompt,
          userPrompt,
          kind,
          cloudFallback: cloudFallback,
          cloudFirst: cloudFirst,
          onSource: (source) => generatedSource = source,
        );
        return AiCachedAnswer(
          text: text,
          source: generatedSource,
          model: route,
          cacheable: pro == null || generatedSource != 'Cloud · FreeAI',
        );
      },
    );
    onSource?.call(answer.source ?? 'Cache · ${answer.model ?? route}');
    return answer.text;
  }

  Future<String> _sendBriefingUncached(
    AiCoachSettings settings,
    String toonContext,
    String systemPrompt,
    String userPrompt,
    String kind, {
    bool cloudFallback = false,
    bool cloudFirst = false,
    void Function(String source)? onSource,
  }) async {
    if (!settings.readyForBriefing) {
      throw StateError('AI Coach is not configured.');
    }
    systemPrompt +=
        BriefingBrief.parse(toonContext)?.scheduleInstruction(tr) ?? '';
    final messages = [
      ChatMessage(
        text:
            '$userPrompt Write it in ${coachLanguageName()}, with correct '
            'spelling and capitalization.',
        isUser: true,
      ),
    ];
    if (cloudFirst) {
      try {
        final result = await _sendBriefingCloud(
          messages,
          toonContext,
          kind,
          systemPrompt,
        );
        return _finishBriefing(
          result.text,
          toonContext,
          kind,
          source: result.source,
          onSource: onSource,
        );
      } catch (e) {
        log('[AiBriefing] Fjelia AI cloud failed; the device writes it: $e');
      }
    }
    log(
      '[AiBriefing] route provider=${settings.provider.name} '
      'local=${settings.localModelBriefing} (enabled=${settings.enabled}, '
      'supported=${settings.localModelAvailable}, '
      'installed=${settings.localModelInstalled}, model=${settings.model})',
    );
    // The local model the athlete chose writes it; Apple Intelligence and
    // then the cloud only when it fails.
    if (settings.localModelBriefing) {
      try {
        final reply = await _sendLocalQwen(
          settings.model,
          messages,
          toonContext,
          briefingInstructions: systemPrompt,
          kind: kind,
        );
        if (_acceptBriefing(reply, toonContext, kind).text != null ||
            (!settings.onDeviceAvailable && !cloudFallback)) {
          return _finishBriefing(
            reply,
            toonContext,
            kind,
            source: 'Lokal · ${localModelSpec(settings.model).label}',
            onSource: onSource,
          );
        }
        log('[AiBriefing] local model reply not usable; next route writes it');
      } catch (e) {
        if (!settings.onDeviceAvailable && !cloudFallback) rethrow;
        log('[AiBriefing] local model failed; next route writes it: $e');
      }
    }
    if (settings.onDeviceAvailable) {
      try {
        var reply = await _sendAppleIntelligence(
          messages,
          toonContext,
          systemPrompt: systemPrompt,
          kind: kind,
        );
        // Apple Intelligence runs here, so the briefing is its own: an answer
        // that cannot be shown gets one firmer try before the app's own text
        // stands in, rather than a rule text now and Apple's at the next sync.
        if (reply != null &&
            _acceptBriefing(reply, toonContext, kind).text == null) {
          log('[AiBriefing] Apple reply not usable, asking once more firmly');
          try {
            reply =
                await _sendAppleIntelligence(
                  messages,
                  toonContext,
                  systemPrompt: systemPrompt,
                  kind: kind,
                  firmly: true,
                ) ??
                reply;
          } catch (e) {
            // The first answer is still there for the app's own text.
            log('[AiBriefing] firmer Apple try failed: $e');
          }
        }
        if (reply != null) {
          return _finishBriefing(
            reply,
            toonContext,
            kind,
            source: 'Lokal · Apple Intelligence',
            onSource: onSource,
          );
        }
        if (!cloudFallback) throw StateError(tr.appleNotAvailableOnDevice);
      } catch (e) {
        if (!cloudFallback) rethrow;
        log(
          '[AiBriefing] Apple Intelligence failed; using consented cloud: $e',
        );
      }
    } else if (!cloudFallback) {
      throw StateError(tr.appleNotAvailableOnDevice);
    }
    final result = await _sendBriefingCloud(
      messages,
      toonContext,
      kind,
      systemPrompt,
    );
    return _finishBriefing(
      result.text,
      toonContext,
      kind,
      source: result.source,
      onSource: onSource,
    );
  }

  /// Fixed briefing routes: Apple Intelligence first, then the Fjelia gateway.
  /// Free installations use `default`; active Pro installations use `ProAI`.
  /// LiteLLM controls which upstream model each alias resolves to.
  Future<({String text, String source})> _sendBriefingCloud(
    List<ChatMessage> messages,
    String toonContext,
    String kind,
    String systemPrompt,
  ) async {
    final refused = RegExp(r'failed \((400|401|403|404|422|429|5\d\d)\)');
    final pro = await _activePro();
    if (pro != null) {
      for (final model in const [proAiModel]) {
        try {
          final reply = await _sendOpenAiCompatible(
            freeAiChatCompletionsUri,
            pro.key,
            model,
            messages,
            toonContext,
            systemPrompt: systemPrompt,
            freeAiKind: kind,
            anonymous: true,
          );
          return (text: reply, source: 'Cloud · $model');
        } on StateError catch (e) {
          if (!refused.hasMatch(e.message)) rethrow;
          log('[FjeliaPro] briefing model $model refused: ${e.message}');
        }
      }
    }
    final key = (await _store.readApiKey(AiProvider.freeAi))?.trim();
    if (key == null || key.isEmpty) {
      throw StateError('Fjelia AI cloud is unavailable.');
    }
    final reply = await _sendOpenAiCompatible(
      freeAiChatCompletionsUri,
      key,
      'default',
      messages,
      toonContext,
      systemPrompt: systemPrompt,
      freeAiKind: kind,
    );
    return (text: reply, source: 'Cloud · FreeAI');
  }

  Future<String> _sendCloud(
    AiCoachSettings settings,
    List<ChatMessage> messages,
    String toonContext,
    String kind, {
    String? systemPrompt,
    void Function(String source)? onSource,
  }) async {
    final provider = settings.provider;
    final key = (await _store.readApiKey(provider))?.trim();
    if (key == null || key.isEmpty) {
      throw StateError('Missing ${_providerLabel(provider)} API key.');
    }
    final history = _historyText(messages);
    final tabled = compactToon(toonContext);
    final rules = _system(systemPrompt, tabled);
    log(
      '[AiSize] kind=$kind context ${_sizeChange(toonContext, tabled)} '
      'rules ${_size(rules)} history ${_size(history)} '
      'total_tokens_est=${_tokens(tabled) + _tokens(rules) + _tokens(history)}',
    );
    if (provider != AiProvider.freeAi) {
      _logGeneration(provider, settings.model, kind);
    }
    switch (provider) {
      case AiProvider.freeAi:
        // With FjeliaPro the same service answers with the chosen Pro model,
        // on the subscription's own key and budget. Without an active
        // subscription neither Pro model is ever asked.
        final pro = await _activePro();
        if (pro != null) {
          for (final model in const [proAiModel]) {
            try {
              final reply = await _sendOpenAiCompatible(
                freeAiChatCompletionsUri,
                pro.key,
                model,
                messages,
                toonContext,
                systemPrompt: systemPrompt,
                freeAiKind: kind,
                // The free tier's per-installation budget does not apply.
                anonymous: true,
              );
              onSource?.call('Cloud · $model');
              return reply;
            } on StateError catch (e) {
              // A Pro key past its monthly budget (HTTP 422), or otherwise
              // blocked, is refused; Free AI should still answer.
              final refused = RegExp(
                r'failed \((400|401|403|404|422|429|503)\)',
              ).hasMatch(e.message);
              if (!refused) rethrow;
              log('[FjeliaPro] $model refused: ${e.message}');
            }
          }
        }
        final reply = await _sendOpenAiCompatible(
          freeAiChatCompletionsUri,
          key,
          'default',
          messages,
          toonContext,
          systemPrompt: systemPrompt,
          freeAiKind: kind,
        );
        onSource?.call('Cloud · FreeAI');
        return reply;
      case AiProvider.mistral:
        return _sendTaggedCloudReply(
          _sendOpenAiCompatible(
            Uri.parse('https://api.mistral.ai/v1/chat/completions'),
            key,
            settings.model,
            messages,
            toonContext,
            systemPrompt: systemPrompt,
          ),
          'Cloud · Mistral · ${settings.model}',
          onSource,
        );
      case AiProvider.openai:
        return _sendTaggedCloudReply(
          _sendOpenAiCompatible(
            Uri.parse('https://api.openai.com/v1/chat/completions'),
            key,
            settings.model,
            messages,
            toonContext,
            systemPrompt: systemPrompt,
          ),
          'Cloud · OpenAI · ${settings.model}',
          onSource,
        );
      case AiProvider.anthropic:
        return _sendTaggedCloudReply(
          _sendAnthropic(
            key,
            settings.model,
            messages,
            toonContext,
            systemPrompt: systemPrompt,
          ),
          'Cloud · Anthropic · ${settings.model}',
          onSource,
        );
      case AiProvider.gemini:
        return _sendTaggedCloudReply(
          _sendGemini(
            key,
            settings.model,
            messages,
            toonContext,
            systemPrompt: systemPrompt,
          ),
          'Cloud · Gemini · ${settings.model}',
          onSource,
        );
      case AiProvider.deepseek:
        return _sendTaggedCloudReply(
          _sendOpenAiCompatible(
            Uri.parse('https://api.deepseek.com/chat/completions'),
            key,
            settings.model,
            messages,
            toonContext,
            systemPrompt: systemPrompt,
          ),
          'Cloud · DeepSeek · ${settings.model}',
          onSource,
        );
      case AiProvider.appleIntelligence:
        throw StateError(tr.appleNotAvailableOnDevice);
      case AiProvider.localQwen:
        throw StateError('Local Qwen must not be sent to a cloud endpoint.');
    }
  }

  Future<String> _sendTaggedCloudReply(
    Future<String> request,
    String source,
    void Function(String source)? onSource,
  ) async {
    final reply = await request;
    onSource?.call(source);
    return reply;
  }

  Future<String> _sendOpenAiCompatible(
    Uri uri,
    String apiKey,
    String model,
    List<ChatMessage> messages,
    String toonContext, {
    String? systemPrompt,
    String? freeAiKind,
    bool anonymous = false,
  }) async {
    final installationId = freeAiKind == null
        ? null
        : await _store.readFreeAiInstallationId();
    final body = jsonEncode(<String, Object>{
      'model': model,
      'user': ?(anonymous ? null : installationId),
      'temperature': 0.3,
      'messages': [
        // One system message: chat templates of open models (Mistral, Qwen
        // behind Free AI) reject a second one with "System message must be
        // at the beginning".
        {'role': 'system', 'content': _cloudSystem(systemPrompt, toonContext)},
        for (final m in messages)
          {'role': m.isUser ? 'user' : 'assistant', 'content': m.text},
      ],
    });
    Future<http.Response> request() => _http.post(
      uri,
      headers: {
        'Authorization': 'Bearer $apiKey',
        'Content-Type': 'application/json',
      },
      body: body,
    );
    final response = freeAiKind == null
        ? await request()
        : await _postFreeAi(request, model, freeAiKind, installationId!);
    _throwIfFailed(response);
    final json = jsonDecode(utf8.decode(response.bodyBytes)) as Map;
    _logResolvedModel(uri.host, model, json['model']);
    final text =
        ((json['choices'] as List?)?.first as Map?)?['message']?['content'];
    final trimmed = (text as String?)?.trim() ?? '';
    return trimmed.isEmpty ? 'No response content returned.' : trimmed;
  }

  /// Every attempt sends the same payload that the user approved.
  Future<http.Response> _postFreeAi(
    Future<http.Response> Function() request,
    String model,
    String kind,
    String installationId,
  ) async {
    for (var attempt = 1; ; attempt++) {
      _logGeneration(
        AiProvider.freeAi,
        model,
        kind,
        attempt: attempt,
        installationId: installationId,
      );
      String reason;
      try {
        final response = await request().timeout(
          kind == 'planning'
              ? freeAiPlanningRequestTimeout
              : freeAiRequestTimeout,
        );
        if (!const {502, 503, 504}.contains(response.statusCode) ||
            attempt >= freeAiMaxAttempts) {
          return response;
        }
        reason = 'http_${response.statusCode}';
      } on TimeoutException {
        if (attempt >= freeAiMaxAttempts) rethrow;
        reason = 'timeout';
      } on http.ClientException {
        if (attempt >= freeAiMaxAttempts) rethrow;
        reason = 'connection';
      }
      final pause = Duration(seconds: attempt);
      log(
        '[AiGeneration] retry kind=$kind provider=freeAi '
        'service=$freeAiHost nextAttempt=${attempt + 1} '
        'delayMs=${pause.inMilliseconds} reason=$reason',
      );
      await Future<void>.delayed(pause);
    }
  }

  /// Claude Messages API. Current Claude models think adaptively and reject
  /// non-default sampling parameters, so no `temperature` is sent; effort is
  /// kept low for short coaching answers, and server-side fallback retries a
  /// classifier refusal on another model.
  Future<String> _sendAnthropic(
    String apiKey,
    String model,
    List<ChatMessage> messages,
    String toonContext, {
    String? systemPrompt,
  }) async {
    final fallbackCapable = const {
      'claude-fable-5-1',
      'claude-opus-5-5',
      'claude-sonnet-5-5',
    }.contains(model);
    final body = jsonEncode(<String, Object>{
      'model': model,
      'max_tokens': 16000,
      'output_config': {'effort': 'low'},
      'system': _cloudSystem(systemPrompt, toonContext),
      'messages': [
        for (final m in messages)
          {'role': m.isUser ? 'user' : 'assistant', 'content': m.text},
      ],
      if (fallbackCapable) 'fallbacks': 'default',
    });
    final response = await _http.post(
      Uri.parse('https://api.anthropic.com/v1/messages'),
      headers: {
        'x-api-key': apiKey,
        'anthropic-version': '2023-06-01',
        if (fallbackCapable)
          'anthropic-beta': 'server-side-fallback-2026-07-01',
        'Content-Type': 'application/json',
      },
      body: body,
    );
    _throwIfFailed(response);
    final json = jsonDecode(utf8.decode(response.bodyBytes)) as Map;
    _logResolvedModel('api.anthropic.com', model, json['model']);
    if (json['stop_reason'] == 'refusal') {
      throw StateError('Claude declined this request.');
    }
    final text = ((json['content'] as List?) ?? const [])
        .map((b) => b is Map && b['type'] == 'text' ? (b['text'] ?? '') : '')
        .where((t) => (t as String).trim().isNotEmpty)
        .join('\n')
        .trim();
    return text.isEmpty ? 'No response content returned.' : text;
  }

  Future<String> _sendGemini(
    String apiKey,
    String model,
    List<ChatMessage> messages,
    String toonContext, {
    String? systemPrompt,
  }) async {
    final uri = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/'
      '$model:generateContent?key=$apiKey',
    );
    final body = jsonEncode(<String, Object>{
      'systemInstruction': {
        'parts': [
          {'text': _cloudSystem(systemPrompt, toonContext)},
        ],
      },
      'contents': [
        for (final m in messages)
          {
            'role': m.isUser ? 'user' : 'model',
            'parts': [
              {'text': m.text},
            ],
          },
      ],
      'generationConfig': <String, double>{'temperature': 0.3},
    });
    final response = await _http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: body,
    );
    _throwIfFailed(response);
    final json = jsonDecode(utf8.decode(response.bodyBytes)) as Map;
    _logResolvedModel(uri.host, model, json['modelVersion']);
    final text =
        (((json['candidates'] as List?)?.first as Map?)?['content']
                as Map?)?['parts']
            as List?;
    final reply = (text?.first as Map?)?['text'] as String?;
    final trimmed = reply?.trim() ?? '';
    return trimmed.isEmpty ? 'No response content returned.' : trimmed;
  }

  /// Runs on-device; returns null when Apple Intelligence is unavailable.
  Future<String?> _sendAppleIntelligence(
    List<ChatMessage> messages,
    String toonContext, {
    String? systemPrompt,
    String kind = 'chat',
    bool firmly = false,
  }) async {
    final fm = FoundationModelsFramework.instance;
    if (_appleSender == null) {
      final availability = await fm.checkAvailability();
      log(
        '[AiCoach] Apple availability=${availability.isAvailable} '
        'reason=${availability.reasonCode} ${availability.osVersion}',
      );
      if (!availability.isAvailable) return null;
    }

    final locale = coachLocaleTag();
    // Briefings carry the longer rule block, so they start with more room.
    final isBriefing = systemPrompt != null;
    var budget = isBriefing ? 4600 : 3000;
    final retryBudget = isBriefing ? 3600 : 2200;
    var strict = firmly;
    var bare = false;
    var echoed = false;
    var languageRetried = false;
    var forceLanguage = firmly;
    // After Apple's safety filter blocked a request: first its guardrails for
    // rewording the person's own data, then the same data in plain words.
    var permissive = false;
    var neutral = false;
    // The model's own token count sizes the request (iOS 26.4 on): the byte
    // budget is only the first guess. Not after the window was exceeded
    // anyway, or for a retry that wants less data.
    var counted = true;
    final count =
        _appleTokenCounter ??
        (_appleSender == null
            ? (AppleCoachRequest r) => fm.countTokens(r.instructions, r.prompt)
            : null);
    final AppleTokenCounter? counter = count == null
        ? null
        : (r) async {
            final c = await count(r);
            log(
              '[AiCoach] Apple tokens: ${r.inputBytes} bytes = '
              '${c == null ? 'not counted' : '${c.instructions} + ${c.prompt} of ${c.contextSize}'}',
            );
            return c;
          };
    for (var attempt = 0; attempt < 6; attempt++) {
      AppleCoachRequest build(int bytes) => AppleCoachRequest.build(
        messages,
        toonContext,
        briefingInstructions: systemPrompt,
        budget: bytes,
        locale: locale,
        strict: strict,
        includeContext: !bare,
        forceLanguage: forceLanguage,
        permissive: permissive,
        neutral: neutral,
      );
      final request = counted && !echoed && !bare && counter != null
          ? await fitAppleRequest(build, budget: budget, count: counter)
          : build(budget);
      log(
        '[AiCoach] Apple input=${request.inputBytes} bytes, '
        'attempt=${attempt + 1}, locale=$locale, strict=$strict, bare=$bare'
        '${permissive ? ', permissive' : ''}${neutral ? ', neutral' : ''}',
      );
      try {
        _logGeneration(
          AiProvider.appleIntelligence,
          AiProvider.appleIntelligence.defaultModel,
          kind,
          attempt: attempt + 1,
        );
        // sendPrompt creates and disposes a fresh native session per request.
        final text =
            (_appleSender != null
                    ? await _appleSender(request)
                    : (await fm.sendPrompt(
                        request.prompt,
                        instructions: request.instructions,
                        // A low temperature keeps a small model from drifting into
                        // loops and invented figures; the token limit only guards
                        // against a runaway reply (the length comes from the
                        // prompt, as Apple advises).
                        options: GenerationOptionsRequest(
                          temperature: 0.3,
                          // A briefing runs to 90 words (about 220 tokens in
                          // German); the limit only stops a runaway reply.
                          maximumResponseTokens: 400,
                        ),
                        guardrailLevel: request.permissive
                            ? GuardrailLevel.permissive
                            : null,
                      )).content)
                .trim();
        if (looksLikeContextEcho(text) || looksLikeRepetition(text)) {
          // The model repeated the data or itself instead of answering. Try
          // once more with less data; a second failure is reported,
          // never shown.
          log(
            '[AiCoach] Apple gave an unusable reply (attempt=${attempt + 1})',
          );
          if (!echoed) {
            echoed = true;
            budget = retryBudget;
            continue;
          }
          throw AiCoachException(tr.appleUnusableAnswer);
        }
        // Answered in English although the app is not: once more, firmly. (A
        // briefing is checked later and replaced by the app's own text.)
        if (!isBriefing &&
            !languageRetried &&
            looksWrongLanguage(text, activeLocale.languageCode)) {
          log('[AiCoach] Apple answered in the wrong language, asking again');
          languageRetried = true;
          forceLanguage = true;
          continue;
        }
        log(
          '[AiCoach] Apple ✓ attempt=${attempt + 1} strict=$strict bare=$bare'
          '${permissive ? ' permissive' : ''}${neutral ? ' neutral' : ''}',
        );
        final reply = text.isEmpty ? 'No response.' : text;
        return isBriefing
            ? reply
            : _finishLocalChat(
                reply,
                messages,
                toonContext,
                provider: AiProvider.appleIntelligence,
                model: AiProvider.appleIntelligence.defaultModel,
              );
      } catch (e) {
        if (e is AiCoachException) rethrow;
        log('[AiCoach] Apple request failed: $e');
        final msg = e.toString().toLowerCase();
        final contextExceeded =
            msg.contains('prompttoolong') ||
            msg.contains('context window') ||
            msg.contains('exceededcontextwindowsize') ||
            msg.contains('contextsizeexceeded');
        final language =
            msg.contains('unsupportedlanguageorlocale') ||
            msg.contains('unsupported language');
        if (contextExceeded && (counted || budget > retryBudget)) {
          counted = false;
          budget = retryBudget;
          continue;
        }
        if (language && !strict) {
          strict = true;
          continue;
        }
        if (isAppleGuardrailViolation(e)) {
          // Which topics were in it: names only. The text itself (health data)
          // only in debug builds, never in a release log.
          log(
            '[AiCoach] Apple safety filter blocked ${isBriefing ? 'the briefing' : 'the reply'} '
            '(permissive=$permissive, neutral=$neutral); topics: '
            '${appleSensitiveTopics(request).join(', ')}',
          );
          if (kDebugMode) {
            log(
              '[AiCoach] Blocked request (debug only)\n'
              '--- instructions ---\n${request.instructions}\n'
              '--- prompt ---\n${request.prompt}',
            );
          }
          if (!permissive) {
            permissive = true;
            continue;
          }
          if (!neutral) {
            neutral = true;
            continue;
          }
        }
        // Last resort: without health data, to tell a content trigger
        // apart from a device-level language problem.
        if (language && !bare) {
          bare = true;
          continue;
        }
        throw AiCoachException(appleCoachFailureMessage(e));
      }
    }
    throw AiCoachException(tr.appleCouldNotAnswer);
  }

  void _throwIfFailed(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) return;
    var message = response.body;
    try {
      final json = jsonDecode(response.body);
      final error = json is Map ? json['error'] : null;
      if (error is Map && error['message'] != null) {
        message = error['message'] as String;
      } else if (error is String) {
        message = error;
      }
    } catch (_) {}
    throw StateError(
      'Provider request failed (${response.statusCode}): $message',
    );
  }
}

/// Whether a briefing already names today's plan, so the app's sentence
/// ("Für heute ist 1 Einheit geplant.") is not added a second time. Small
/// models rephrase it ("Heute ist 1 Einheit geplant.", "… geplant und die
/// Belastung …"): it counts when one sentence of the briefing has the
/// sentence's number and its longer words, in any order and language.
bool mentionsSchedule(String text, String schedule) {
  final lower = text.toLowerCase();
  final wanted = schedule.toLowerCase().replaceFirst(RegExp(r'[.!?…]+$'), '');
  if (lower.contains(wanted)) return true;
  final numbers = RegExp(r'\d+').allMatches(wanted).map((m) => m.group(0)!);
  final words = RegExp(
    r'[\p{L}]{5,}',
    unicode: true,
  ).allMatches(wanted).map((m) => m.group(0)!).toSet();
  if (words.isEmpty) return false;
  return lower
      .split(RegExp(r'(?<=[.!?…])\s+'))
      .any(
        (sentence) =>
            numbers.every(
              (n) => RegExp('(?<!\\d)$n(?!\\d)').hasMatch(sentence),
            ) &&
            words.every(sentence.contains),
      );
}
