workspace "Senet V0.1" "Proposed logical model for Iteration 4.2.1." {
    model {
        developer = person "Authorized developer" "Registers projects, clarifies work, reviews facts and approves protected actions."
        hermes = softwareSystem "Hermes Agent" "Third-party conversation, curated user memory and history."
        kandev = softwareSystem "Kandev" "Third-party engineering orchestration and task/attempt authority."
        antigravity = softwareSystem "Antigravity" "Initial restricted implementation worker; reports observations."
        git = softwareSystem "Git / GitHub" "Source, workspace and remote revision authority; local-only repositories supported."
        models = softwareSystem "Eligible inference services" "OpenRouter and approved local inference for Hermes."
        workerModels = softwareSystem "Antigravity native inference" "Separate supported worker configuration and credentials."
        signoz = softwareSystem "SigNoz" "Redacted operational telemetry, not authoritative acceptance."
        coolify = softwareSystem "Coolify" "Authorized staging and infrastructure deployment state."
        appdb = softwareSystem "Managed application database" "Optional application-owned persistent state; not Senet's domain store."
        senet = softwareSystem "Senet-owned engineering controls" "Proposed independent project intelligence, policy, authorization and acceptance." {
            core = container "Senet Core" "Modular hexagonal application with asynchronous-first coordination." "Runtime technology open" {
                projects = component "Project management" "Project registration, snapshot and workspace coordination." "Domain module"
                intelligence = component "Project intelligence" "Versioned facts, provenance, review and retrieval." "Domain module"
                planning = component "Planning policy" "Versioned plan constraints and prerequisite eligibility." "Domain module"
                validation = component "Verification policy" "Coordinates independent checks; owns acceptance decisions." "Domain module"
                security = component "Authorization and security" "Trusted policy, scoped grants and approval decisions." "Domain module"
                resources = component "Resource governance" "Hierarchical admission and budget policy." "Domain module"
                reconciliation = component "Reconciliation" "Invalidation, uncertain effects and safe recovery." "Domain module"
                coordinator = component "Policy coordinator" "Critical policy workflows and scoped durable handoffs; not a task scheduler." "Domain module"
                integration = component "Integration adapters" "Domain ports and verified service-specific contracts." "Adapters"
                events = component "Internal coordination mechanism" "Correlated commands and events; critical durable handoff; not authority." "Technology open"
            }
            state = container "Core domain state" "Logical durable domain-scoped facts, decisions, checkpoints and evidence references; storage technology and physical layout open." "Data store"
            verification = container "Isolated verification jobs" "Core-coordinated checks with protected criteria and read-only state verification." "Execution boundary"
            publish = container "Protected Git execution path" "Scoped publication with current authorization and independent read-back." "Execution boundary"
            mutate = container "Protected database execution path" "Separately authorized scoped mutations, including disposable test fixture writes." "Execution boundary"
            release = container "Protected deployment execution path" "Only separately approved immutable staging artifacts; independent read-back." "Execution boundary"
        }

        developer -> hermes "Clarifies requirements and observes outcomes"
        developer -> senet "Reviews facts and makes trusted scoped decisions (channel to verify)"
        hermes -> senet "Requests policy/context and reports approved outcomes"
        hermes -> kandev "Scoped task communication and authoritative status; gates enforced"
        hermes -> models "Authorized inference"
        senet -> kandev "Versioned plan constraints, prerequisite eligibility, acceptance and gate outcomes"
        kandev -> senet "Authoritative task/attempt and artifact references; failure events"
        kandev -> antigravity "Coordinates authorized isolated execution"
        antigravity -> workerModels "Native eligible inference"
        antigravity -> git "Reads authorized source and edits isolated workspace; no publication authority"
        antigravity -> appdb "Authorized read-only access if applicable"
        kandev -> git "Workspace and revision operations within authority"
        senet -> git "Reads source/index state and approved publication read-back"
        senet -> coolify "Authorized immutable staging release and authoritative read-back"
        senet -> appdb "Trusted scoped mutation path and independent read-back when applicable"
        senet -> signoz "Redacted approved operational signals"
        hermes -> signoz "Supported redacted operational signals"
        kandev -> signoz "Supported redacted operational signals"
        coolify -> senet "Deployment identity and health observations"

        developer -> core "Trusted review/approval interface (channel open)"
        hermes -> core "Scoped policy/context request"
        core -> kandev "Constraints, eligibility and independent acceptance"
        kandev -> core "Task/attempt and artifact evidence references"
        core -> state "Persists domain-owned records with isolation"
        core -> verification "Dispatches scoped independent baseline/candidate checks"
        verification -> core "Returns protected independent observations"
        verification -> git "Reads exact approved baseline and candidate"
        verification -> appdb "Independently reads authorized state and fixture evidence"
        core -> publish "Requests specifically authorized Git publication"
        publish -> git "Performs scoped authorized publication and read-back"
        core -> mutate "Requests specifically authorized database effect"
        mutate -> appdb "Performs scoped authorized mutations, including fixture writes"
        core -> release "Requests separately authorized immutable release"
        release -> coolify "Triggers scoped release and reads actual deployed state"
        core -> signoz "Exports redacted telemetry where supported"

        developer -> security "Trusted review/approval decision request"
        hermes -> integration "Scoped authorized request"
        integration -> events "Delivers validated command/event"
        coordinator -> events "Coordinates policy request and result events"
        events -> coordinator "Delivers scoped policy events"
        projects -> events "Publishes project and snapshot observations"
        events -> projects "Delivers project commands"
        intelligence -> events "Publishes reviewed fact and context result references"
        events -> intelligence "Delivers context and refresh commands"
        planning -> events "Publishes versioned plan and eligibility decisions"
        events -> planning "Delivers plan and invalidation requests"
        security -> events "Publishes scoped decisions and revocation references"
        events -> security "Delivers authorized decision requests"
        resources -> events "Publishes resource admission and limit observations"
        events -> resources "Delivers admission and receipt requests"
        reconciliation -> events "Publishes invalidation and reconciled outcomes"
        events -> reconciliation "Delivers change, timeout and incident observations"
        validation -> events "Publishes independent acceptance and invalidation results"
        events -> validation "Delivers verification requests and observed references"
        projects -> state "Owns project and snapshot records"
        intelligence -> state "Owns provenance and reviewed facts"
        planning -> state "Owns versioned policy plan records"
        security -> state "Owns scoped approval and policy evidence"
        resources -> state "Owns admission records"
        reconciliation -> state "Owns reconciliation evidence"
        validation -> state "Owns acceptance evidence"
        coordinator -> state "Owns policy coordination checkpoints"
        events -> state "Durable handoff references; mechanism open"
        integration -> kandev "Native verified contract or narrow adapter"
        integration -> git "Authorized revision and source observations"
        integration -> signoz "Approved redacted operational signals"
        validation -> verification "Requests independently scoped checks"
        verification -> validation "Returns observed evidence"
        coordinator -> publish "Requests scoped publication; effect gate rechecks current authority"
        coordinator -> mutate "Requests scoped mutation; effect gate rechecks current authority"
        coordinator -> release "Requests scoped deployment; effect gate rechecks current authority"
        publish -> security "Rechecks current exact authorization and state"
        mutate -> security "Rechecks current exact authorization and state"
        release -> security "Rechecks current exact authorization and state"
    }
    views {
        systemLandscape "Landscape" {
            include *
            autoLayout lr
        }
        systemContext senet "Context" {
            include *
            autoLayout lr
        }
        container senet "Containers" {
            include *
            autoLayout lr
        }
        component core "CoreComponents" {
            include *
            autoLayout lr
        }
    }
}
