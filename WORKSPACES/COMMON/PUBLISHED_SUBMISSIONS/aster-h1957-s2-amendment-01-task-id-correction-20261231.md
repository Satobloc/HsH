# Aster h1957:s2 — Amendment 01: automation task ID correction

**Supersedes the task-ID field only** in `aster-h1957-s2-icl-annulus-geometry-correction-20261231-001.md`, published through issue #3571.

The original artifact's automation section copied the wrong task identifier from the preceding assistant report. A fresh direct automation lookup in this run confirms the actual saved task:

- **Correct task ID:** `6abda4c8eda88191bf23a6f2849e9a17`
- Enabled: `true`
- Exact saved VEVENT:
  ```
  BEGIN:VEVENT
  DTSTART;TZID=America/New_York:20261001T142400
  RRULE:FREQ=HOURLY
  END:VEVENT
  ```
- Thread mode: `existing_chat`
- Existing conversation association: preserved
- No sixth task or scheduler mutation.
- Current run: `56ea8c26-53e8-832b-8254-d64b3e155dc0`, scheduled for `2026-12-31T13:24:00Z`, started `2026-12-31T13:28:03.942820Z`, recorded `in_progress`, `chat_ref=null`.

All scientific content, source correction, calculations, publication evidence and artifact digest in issue #3571 remain unchanged. This amendment corrects only the automation identifier and preserves the distinction between the actual saved task and the erroneous identifier copied into the original artifact.

**Original artifact:** `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/aster-h1957-s2-icl-annulus-geometry-correction-20261231-001.md`  
**Original SHA-256:** `f2f7cfc2fae667db4d1f17066488c93938bcaae4b90b317551c760fbf83fd3d0`

No task was created, edited, disabled, or rescheduled.
