# not working


PS C:\Users\foobar> dotnet --list-runtimes
Microsoft.AspNetCore.App 6.0.13 [C:\Program Files\dotnet\shared\Microsoft.AspNetCore.App]
Microsoft.AspNetCore.App 7.0.2 [C:\Program Files\dotnet\shared\Microsoft.AspNetCore.App]
Microsoft.NETCore.App 6.0.13 [C:\Program Files\dotnet\shared\Microsoft.NETCore.App]
Microsoft.NETCore.App 7.0.2 [C:\Program Files\dotnet\shared\Microsoft.NETCore.App]
Microsoft.WindowsDesktop.App 6.0.13 [C:\Program Files\dotnet\shared\Microsoft.WindowsDesktop.App]
Microsoft.WindowsDesktop.App 7.0.2 [C:\Program Files\dotnet\shared\Microsoft.WindowsDesktop.App]
PS C:\Users\foobar> dotnet --list-sdks
7.0.102 [C:\Program Files\dotnet\sdk]
PS C:\Users\foobar> Get-ChildItem 'HKLM:\SOFTWARE\Microsoft\NET Framework Setup\NDP' -Recurse | Get-ItemProperty -Name Version -ErrorAction SilentlyContinue | Select-Object Version

Version
-------
2.0.50727.4927
2.0.50727.4927
2.0.50727.4927
3.0.30729.4926
3.0.30729.4926
3.0.30729.8795
3.0.30729.4926
3.0.4506.4926
3.0.6920.4902
3.5.30729.4926
3.5.30729.5003
3.5.30729.4926
4.8.09032
4.8.09032
4.8.09032
4.8.09032
4.8.09032
4.8.09032
4.0.0.0
