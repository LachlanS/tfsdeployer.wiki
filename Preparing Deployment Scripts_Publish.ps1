$droplocation = $TfsDeployerBuildData.DropLocation
$webdestinationpath = "C:\Program Files\Crmonline\Web\"
new-item —force -path $webdestinationpath -itemtype "directory"
get-childitem $webdestinationpath | remove-item -force -recurse
$websourcepath = $droplocation + "\Release\PublishedWebsites\CrmOnTimeWeb\"
get—childitem $websourcepath | copy—item —force —recurse —destination $webdestinationpath