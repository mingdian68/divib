# 启用 TLS 1.0, TLS 1.1, TLS 1.2, 和 TLS 1.3
Write-Host "启用 TLS 1.0, TLS 1.1, TLS 1.2, 和 TLS 1.3..."
$secureProtocolsPath = 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Internet Settings'
$secureProtocolsValue = 0x2A80

# 设置 SecureProtocols
New-ItemProperty -Path $secureProtocolsPath -Name 'SecureProtocols' -Value $secureProtocolsValue -PropertyType DWord -Force -ErrorAction Stop

# 禁用 IE 代理服务器
Write-Host "禁用 IE 代理服务器..."
Set-ItemProperty -Path $secureProtocolsPath -Name 'ProxyEnable' -Value 0 -Force -ErrorAction Stop

Write-Host "所有设置已成功更新。"
