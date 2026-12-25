@echo off
setlocal
set "BASE=http://localhost:8080/JavaEEwork"

echo === Deployment verification ===
echo [1] login page
curl -s -o nul -w "  status=%%{http_code}\n" "%BASE%/pages/user/login.jsp"

echo [2] health check
curl -s -w "\n  status=%%{http_code}\n" "%BASE%/health.jsp"

echo [3] public booklist action
curl -s -o nul -w "  status=%%{http_code}\n" "%BASE%/booklist_public.action"

echo.
echo === Business-rule HTTP checks (R1-R4) ===
echo Anonymous requests to protected *.action expect 302 (LoginFilter redirect).
echo Rule-level assertions: docs/测试/测试用例与测试报告.md + docs/测试/screenshots/.
echo.
echo [R1] booklist_add.action    (same-name check entry)     expect 302
curl -s -o nul -w "  status=%%{http_code}\n" "%BASE%/booklist_add.action"

echo [R2] booklist_public.action (visibility boundary)       expect 200
curl -s -o nul -w "  status=%%{http_code}\n" "%BASE%/booklist_public.action"

echo [R3] booklist_update.action (modify-by audit entry)     expect 302
curl -s -o nul -w "  status=%%{http_code}\n" "%BASE%/booklist_update.action"

echo [R4] booklist_delete.action (owner-only entry)          expect 302
curl -s -o nul -w "  status=%%{http_code}\n" "%BASE%/booklist_delete.action"

endlocal
