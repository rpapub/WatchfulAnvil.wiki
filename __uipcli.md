


O:\UiPath.CLI.Windows.24.12.9166.2449\tools\uipcli.exe run T:\pack-options.json

O:\UiPath.CLI.Windows.24.12.9166.2449\tools\uipcli.exe run T:\analyze-options.json

O:\UiPath.CLI.Windows.24.12.9166.2449\tools\uipcli.exe run T:\restore-options.json


pack-options.json

```JSON
{
  "type": "PackOptions",
  "options": {
    "projectPath": "T:\\Scratch\\project.json",
    "destinationFolder": "T:\\",
    "version": "",
    "autoVersion": true,
    "outputType": "Process",
    "splitOutput": false,
    "repositoryUrl": "",
    "repositoryCommit": "",
    "repositoryBranch": "",
    "repositoryType": "",
    "projectUrl": "",
    "releaseNotes": "",

    "username": "",
    "password": "",
    "refreshToken": "",
    "accountName": "",
    "accountForApp": "",
    "applicationId": "",
    "applicationSecret": "",
    "applicationScope": "",
    "organizationUnit": "",
    "orchestratorUrl": "",
    "orchestratorTenant": "",
    "libraryIdentityUrl": "",

    "disableTelemetry": true,
    "disableBuiltInNugetFeeds": true,
    "traceLevel": "Information",
    "language": "en-US"
  }
}

```

pack-options.schema.json

```JSON
{
  "$schema": "http://json-schema.org/draft-07/schema#",
  "title": "PackOptions",
  "type": "object",
  "required": ["type", "options"],
  "properties": {
    "type": {
      "type": "string",
      "const": "PackOptions"
    },
    "options": {
      "type": "object",
      "required": ["projectPath", "destinationFolder"],
      "properties": {
        "projectPath": {
          "type": "string"
        },
        "destinationFolder": {
          "type": "string"
        },
        "version": {
          "type": "string"
        },
        "autoVersion": {
          "type": "boolean"
        },
        "outputType": {
          "type": "string",
          "enum": ["Process", "Library", "Tests", "Objects"]
        },
        "splitOutput": {
          "type": "boolean"
        },
        "repositoryUrl": {
          "type": "string"
        },
        "repositoryCommit": {
          "type": "string"
        },
        "repositoryBranch": {
          "type": "string"
        },
        "repositoryType": {
          "type": "string"
        },
        "projectUrl": {
          "type": "string"
        },
        "releaseNotes": {
          "type": "string"
        },
        "username": {
          "type": "string"
        },
        "password": {
          "type": "string"
        },
        "refreshToken": {
          "type": "string"
        },
        "accountName": {
          "type": "string"
        },
        "accountForApp": {
          "type": "string"
        },
        "applicationId": {
          "type": "string"
        },
        "applicationSecret": {
          "type": "string"
        },
        "applicationScope": {
          "type": "string"
        },
        "organizationUnit": {
          "type": "string"
        },
        "orchestratorUrl": {
          "type": "string"
        },
        "orchestratorTenant": {
          "type": "string"
        },
        "authorizationUrl": {
          "type": "string"
        },
        "language": {
          "type": "string"
        },
        "traceLevel": {
          "type": "string",
          "enum": ["None", "Critical", "Error", "Warning", "Information", "Verbose"]
        },
        "disableTelemetry": {
          "type": "boolean"
        },
        "disableBuiltInNugetFeeds": {
          "type": "boolean"
        }
      }
    }
  }
}

```

analyze-options.json

```JSON
{
  "type": "AnalyzeOptions",
  "options": {
    "projectPath": "T:\\Scratch\\project.json",
    "resultFilePath": "T:\\Scratch\\analyzer-results.json",

    "analyzerTraceLevel": "Error",
    "stopOnRuleViolation": false,
    "treatWarningsAsErrors": false,
    "ignoredRules": "",

    "governanceFilePath": "C:\\Users\\cpm\\Desktop\\uipath.policy.Development.CPRIMA.json",

    "username": "",
    "password": "",
    "refreshToken": "",
    "accountName": "",
    "accountForApp": "",
    "applicationId": "",
    "applicationSecret": "",
    "applicationScope": "OR.Folders OR.Execution OR.Libraries OR.Settings.Read",

    "organizationUnit": "",
    "orchestratorUrl": "https://cloud.uipath.com/<account>/<tenant>",
    "orchestratorTenant": "<tenant>",
    "identityUrl": "https://cloud.uipath.com/identity",

    "disableTelemetry": true,
    "disableBuiltInNugetFeeds": true,
    "traceLevel": "Information",
    "language": "en-US"
  }
}
```


analyze-options.schema.json

```JSON
{
  "$schema": "http://json-schema.org/draft-07/schema#",
  "title": "AnalyzeOptions",
  "type": "object",
  "required": ["type", "options"],
  "properties": {
    "type": {
      "type": "string",
      "const": "AnalyzeOptions"
    },
    "options": {
      "type": "object",
      "required": ["projectPath"],
      "properties": {
        "projectPath": {
          "type": "string",
          "description": "Path to the project.json file"
        },
        "resultFilePath": {
          "type": "string",
          "description": "Full path to the output result JSON"
        },
        "analyzerTraceLevel": {
          "type": "string",
          "enum": ["Off", "Error", "Warning", "Info", "Verbose"]
        },
        "stopOnRuleViolation": {
          "type": "boolean"
        },
        "treatWarningsAsErrors": {
          "type": "boolean"
        },
        "governanceFilePath": {
          "type": "string"
        },
        "ignoredRules": {
          "type": "string",
          "description": "Comma-separated rule IDs"
        },
        "orchestratorUrl": {
          "type": "string"
        },
        "orchestratorTenant": {
          "type": "string"
        },
        "identityUrl": {
          "type": "string"
        },
        "username": {
          "type": "string"
        },
        "password": {
          "type": "string"
        },
        "refreshToken": {
          "type": "string"
        },
        "accountName": {
          "type": "string"
        },
        "accountForApp": {
          "type": "string"
        },
        "applicationId": {
          "type": "string"
        },
        "applicationSecret": {
          "type": "string"
        },
        "applicationScope": {
          "type": "string",
          "description": "Space-separated OAuth scopes"
        },
        "organizationUnit": {
          "type": "string"
        },
        "language": {
          "type": "string"
        },
        "traceLevel": {
          "type": "string",
          "enum": ["None", "Critical", "Error", "Warning", "Information", "Verbose"]
        },
        "disableTelemetry": {
          "type": "boolean"
        },
        "disableBuiltInNugetFeeds": {
          "type": "boolean"
        }
      }
    }
  }
}
```




restore-options.schema.json

```JSON
{
  "$schema": "http://json-schema.org/draft-07/schema#",
  "title": "RestoreOptions",
  "type": "object",
  "required": ["type", "options"],
  "properties": {
    "type": {
      "type": "string",
      "const": "RestoreOptions"
    },
    "options": {
      "type": "object",
      "required": ["projectPath", "restoreFolder"],
      "properties": {
        "projectPath": {
          "type": "string"
        },
        "restoreFolder": {
          "type": "string"
        },
        "nugetConfigFilePath": {
          "type": "string"
        },
        "username": {
          "type": "string"
        },
        "password": {
          "type": "string"
        },
        "refreshToken": {
          "type": "string"
        },
        "accountName": {
          "type": "string"
        },
        "accountForApp": {
          "type": "string"
        },
        "applicationId": {
          "type": "string"
        },
        "applicationSecret": {
          "type": "string"
        },
        "applicationScope": {
          "type": "string"
        },
        "organizationUnit": {
          "type": "string"
        },
        "orchestratorUrl": {
          "type": "string"
        },
        "orchestratorTenant": {
          "type": "string"
        },
        "authorizationUrl": {
          "type": "string"
        },
        "language": {
          "type": "string"
        },
        "traceLevel": {
          "type": "string",
          "enum": ["None", "Critical", "Error", "Warning", "Information", "Verbose"]
        },
        "disableTelemetry": {
          "type": "boolean"
        },
        "disableBuiltInNugetFeeds": {
          "type": "boolean"
        }
      }
    }
  }
}

```