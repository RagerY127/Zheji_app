# 测试登录接口
$loginBody = @{
    email = "userA@test.com"
    password = "password123"
} | ConvertTo-Json -Depth 10

Write-Host "Testing login API..."
try {
    $loginResponse = Invoke-RestMethod -Uri "http://localhost:8080/api/auth/login" -Method POST -ContentType "application/json; charset=utf-8" -Body ([System.Text.Encoding]::UTF8.GetBytes($loginBody))
    Write-Host "Login successful!"
    Write-Host "Token: $($loginResponse.data.token)"
    
    $token = $loginResponse.data.token
    $headers = @{
        "Authorization" = "Bearer $token"
    }
    
    # 测试获取路线列表
    Write-Host "`nTesting get routes API..."
    $routesResponse = Invoke-RestMethod -Uri "http://localhost:8080/api/routes" -Method GET -Headers $headers
    Write-Host "Routes retrieved successfully!"
    Write-Host "Total routes: $($routesResponse.data.Count)"
    
    # 测试获取首页路线
    Write-Host "`nTesting home routes API..."
    $homeResponse = Invoke-RestMethod -Uri "http://localhost:8080/api/routes/home" -Method GET -Headers $headers
    Write-Host "Home routes retrieved successfully!"
    Write-Host "Finished routes: $($homeResponse.data.finished.Count)"
    Write-Host "Editing routes: $($homeResponse.data.editing.Count)"
    Write-Host "Traveling routes: $($homeResponse.data.traveling.Count)"
    
} catch {
    Write-Host "Error: $($_.Exception.Message)"
    if ($_.Exception.Response) {
        $reader = New-Object System.IO.StreamReader($_.Exception.Response.GetResponseStream())
        $reader.BaseStream.Position = 0
        $responseBody = $reader.ReadToEnd()
        Write-Host "Response body: $responseBody"
    }
}
