$env:PYTHONPATH = $PWD

Write-Host "Starting search_agent on port 8001..."
Start-Process powershell -ArgumentList "-NoExit -Command `"`$env:PYTHONPATH='$PWD'; python -m uvicorn agents.search_agent.agent:a2a_app --host localhost --port 8001`""

Write-Host "Starting database_agent on port 8002..."
Start-Process powershell -ArgumentList "-NoExit -Command `"`$env:PYTHONPATH='$PWD'; python -m uvicorn agents.database_agent.agent:a2a_app --host localhost --port 8002`""

Write-Host "Starting synthesis_agent on port 8003..."
Start-Process powershell -ArgumentList "-NoExit -Command `"`$env:PYTHONPATH='$PWD'; python -m uvicorn agents.synthesis_agent.agent:a2a_app --host localhost --port 8003`""

Write-Host "Waiting for A2A specialists to start..."
Start-Sleep -Seconds 5

Write-Host "Starting ADK Web (Orchestrator)..."
adk web agents/orchestrator
