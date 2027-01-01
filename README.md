# ABAP AI Bridge: Fiori, On-Premise Part

Small addition to the [maintenance app](https://github.com/abap-ai-bridge/ai-bridge-fiori) of the ABAP AI Bridge for S/4HANA on premise and private cloud. In Standard ABAP, does not run in ABAP Cloud.

**Status:** in development, not for production. Runs on ABAP Platform 2023. All repositories: [overview](https://github.com/abap-ai-bridge/ai-bridge-base#repositories).

The app can [create tools from a service definition](https://github.com/abap-ai-bridge/ai-bridge-fiori/blob/main/docs/maintenance-app.md#create-tools-from-a-service-definition). The library of SAP that is released for ABAP Cloud only finds service definitions in software components for ABAP Cloud, such as `ZLOCAL`. With this repository the app also finds those in normal customer packages (software component `HOME`) and those of SAP.

| Package | Content |
| --- | --- |
| `ZAIB_FIORI_ONPREM` | top package, below `ZAIB` |
| `ZAIB_ADMIN_ONPREM` | class `ZCL_AIB_SERVICE_READER_OP`: reads service definitions and views with the XCO library of Standard ABAP |

There is nothing to set up: the app uses the class as soon as it is active.

## Installation

Needs release 2023 or later and [ai-bridge-fiori](https://github.com/abap-ai-bridge/ai-bridge-fiori), which must be active first. Create the package `ZAIB_FIORI_ONPREM` with language version *Standard ABAP* and pull this repository into it with abapGit.

## Development

Needs Node.js 24, no SAP system: `npm ci`, then `npm run lint`. GitHub Actions runs it on every push. abaplint does not know the XCO library, so the class can only be tested in the system. The unit tests are in ai-bridge-fiori, `ZCL_AIB_ADMIN_TEST`.

## License

Apache License 2.0
