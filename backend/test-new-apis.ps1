# 测试辙迹API接口

$baseUrl = "http://localhost:8080/api"

# 1. 登录获取token
Write-Host "=== 1. 登录测试 ===" -ForegroundColor Cyan
$loginBody = @{
    email = "userA@test.com"
    password = "password123"
} | ConvertTo-Json

$loginResponse = Invoke-RestMethod -Uri "$baseUrl/auth/login" -Method POST -Body $loginBody -ContentType "application/json"
$token = $loginResponse.data.token
Write-Host "Token: $token" -ForegroundColor Green

$headers = @{
    "Authorization" = "Bearer $token"
}

# 2. 测试关注系统
Write-Host "`n=== 2. 关注系统测试 ===" -ForegroundColor Cyan

# 2.1 关注用户
Write-Host "`n2.1 关注用户C (ID:3)" -ForegroundColor Yellow
$followBody = @{
    followingId = 3
} | ConvertTo-Json
$followResponse = Invoke-RestMethod -Uri "$baseUrl/follows" -Method POST -Body $followBody -ContentType "application/json" -Headers $headers
Write-Host "关注结果: $($followResponse | ConvertTo-Json -Depth 3)" -ForegroundColor Green

# 2.2 获取关注列表
Write-Host "`n2.2 获取用户A的关注列表" -ForegroundColor Yellow
$followingResponse = Invoke-RestMethod -Uri "$baseUrl/follows/following/1" -Method GET -Headers $headers
Write-Host "关注列表: $($followingResponse.data.Count) 人" -ForegroundColor Green

# 2.3 获取粉丝列表
Write-Host "`n2.3 获取用户A的粉丝列表" -ForegroundColor Yellow
$followersResponse = Invoke-RestMethod -Uri "$baseUrl/follows/followers/1" -Method GET -Headers $headers
Write-Host "粉丝列表: $($followersResponse.data.Count) 人" -ForegroundColor Green

# 2.4 检查是否关注
Write-Host "`n2.4 检查是否关注用户C" -ForegroundColor Yellow
$checkResponse = Invoke-RestMethod -Uri "$baseUrl/follows/check/3" -Method GET -Headers $headers
Write-Host "是否关注: $($checkResponse.data)" -ForegroundColor Green

# 2.5 获取关注统计
Write-Host "`n2.5 获取关注统计" -ForegroundColor Yellow
$countResponse = Invoke-RestMethod -Uri "$baseUrl/follows/count/1" -Method GET -Headers $headers
Write-Host "粉丝数: $($countResponse.data.followerCount), 关注数: $($countResponse.data.followingCount)" -ForegroundColor Green

# 3. 测试积分系统
Write-Host "`n=== 3. 积分系统测试 ===" -ForegroundColor Cyan

# 3.1 查询积分余额
Write-Host "`n3.1 查询积分余额" -ForegroundColor Yellow
$balanceResponse = Invoke-RestMethod -Uri "$baseUrl/points/balance" -Method GET -Headers $headers
Write-Host "当前积分: $($balanceResponse.data.points)" -ForegroundColor Green

# 3.2 查询积分历史
Write-Host "`n3.2 查询积分历史" -ForegroundColor Yellow
$historyResponse = Invoke-RestMethod -Uri "$baseUrl/points/history?page=0`&size=5" -Method GET -Headers $headers
Write-Host "积分历史记录数: $($historyResponse.data.content.Count)" -ForegroundColor Green

# 3.3 积分兑换
Write-Host "`n3.3 积分兑换测试" -ForegroundColor Yellow
$exchangeBody = @{
    cost = 10
    item = "测试皮肤"
} | ConvertTo-Json
$exchangeResponse = Invoke-RestMethod -Uri "$baseUrl/points/exchange" -Method POST -Body $exchangeBody -ContentType "application/json" -Headers $headers
Write-Host "兑换结果: 扣除积分 $($exchangeResponse.data.amount), 剩余 $($exchangeResponse.data.balanceAfter)" -ForegroundColor Green

# 4. 测试浏览足迹
Write-Host "`n=== 4. 浏览足迹测试 ===" -ForegroundColor Cyan

# 4.1 记录浏览
Write-Host "`n4.1 记录浏览游记" -ForegroundColor Yellow
$browseBody = @{
    targetType = "journal"
    targetId = 1
} | ConvertTo-Json
$browseResponse = Invoke-RestMethod -Uri "$baseUrl/browse/record" -Method POST -Body $browseBody -ContentType "application/json" -Headers $headers
Write-Host "记录浏览成功" -ForegroundColor Green

# 4.2 获取浏览历史
Write-Host "`n4.2 获取浏览历史" -ForegroundColor Yellow
$browseHistoryResponse = Invoke-RestMethod -Uri "$baseUrl/browse/history?page=0`&size=10" -Method GET -Headers $headers
Write-Host "浏览历史记录数: $($browseHistoryResponse.data.content.Count)" -ForegroundColor Green

# 4.3 删除浏览记录
Write-Host "`n4.3 删除浏览记录" -ForegroundColor Yellow
$deleteResponse = Invoke-RestMethod -Uri "$baseUrl/browse/history/1" -Method DELETE -Headers $headers
Write-Host "删除成功" -ForegroundColor Green

# 5. 取消关注测试
Write-Host "`n=== 5. 取消关注测试 ===" -ForegroundColor Cyan
$unfollowResponse = Invoke-RestMethod -Uri "$baseUrl/follows/3" -Method DELETE -Headers $headers
Write-Host "取消关注成功" -ForegroundColor Green

# 验证取消关注
$checkAfterUnfollow = Invoke-RestMethod -Uri "$baseUrl/follows/check/3" -Method GET -Headers $headers
Write-Host "取消后是否关注: $($checkAfterUnfollow.data)" -ForegroundColor Green

Write-Host "`n=== 所有测试完成 ===" -ForegroundColor Green
