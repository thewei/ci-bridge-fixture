# ci-bridge-fixture

Public-safe fixture used to exercise CI Bridge end to end against real GitHub
(App auth, webhooks, workflow_dispatch, runs, jobs, logs, checks). Contains no
private source, secrets or business data; the gate names mirror a typical
"static + 2 unit shards + aggregate" pipeline.
