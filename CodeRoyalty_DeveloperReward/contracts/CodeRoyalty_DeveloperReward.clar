;; CodeRoyalty - Open Source Monetization & Developer Rewards
;; A comprehensive platform for monetizing open source projects and rewarding contributors

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-not-found (err u101))
(define-constant err-unauthorized (err u102))
(define-constant err-already-exists (err u103))
(define-constant err-invalid-amount (err u104))
(define-constant err-insufficient-balance (err u105))
(define-constant err-invalid-split (err u106))
(define-constant err-invalid-percentage (err u107))
(define-constant err-max-contributors (err u108))
(define-constant err-project-inactive (err u109))
(define-constant err-invalid-tier (err u110))
(define-constant err-bounty-claimed (err u111))
(define-constant err-milestone-incomplete (err u112))

;; Project Status
(define-constant status-active u1)
(define-constant status-paused u2)
(define-constant status-archived u3)
(define-constant status-flagged u4)

;; License Types
(define-constant license-mit u1)
(define-constant license-apache u2)
(define-constant license-gpl u3)
(define-constant license-bsd u4)
(define-constant license-custom u5)

;; Contribution Types
(define-constant contrib-code u1)
(define-constant contrib-documentation u2)
(define-constant contrib-bug-fix u3)
(define-constant contrib-feature u4)
(define-constant contrib-review u5)
(define-constant contrib-testing u6)

;; Sponsorship Tiers
(define-constant tier-supporter u1)
(define-constant tier-contributor u2)
(define-constant tier-sponsor u3)
(define-constant tier-patron u4)

;; Data Variables
(define-data-var project-counter uint u0)
(define-data-var bounty-counter uint u0)
(define-data-var milestone-counter uint u0)
(define-data-var sponsorship-counter uint u0)
(define-data-var timestamp-counter uint u0)
(define-data-var platform-fee-percentage uint u3) ;; 3% platform fee
(define-data-var total-platform-revenue uint u0)

;; Data Maps

;; Project Registry
(define-map projects
    { project-id: uint }
    {
        owner: principal,
        name: (string-ascii 100),
        description: (string-ascii 500),
        repository-url: (string-ascii 200),
        license-type: uint,
        created-timestamp: uint,
        status: uint,
        total-contributors: uint,
        total-revenue: uint,
        total-sponsors: uint,
        total-commits: uint,
        stars: uint,
        is-verified: bool
    }
)

;; Contributors & Revenue Splits
(define-map project-contributors
    { project-id: uint, contributor: principal }
    {
        role: (string-ascii 50),
        contribution-count: uint,
        contribution-types: (list 10 uint),
        revenue-share-percentage: uint,
        total-earned: uint,
        joined-timestamp: uint,
        is-active: bool
    }
)

;; Bounties (for specific tasks/issues)
(define-map bounties
    { bounty-id: uint }
    {
        project-id: uint,
        creator: principal,
        title: (string-ascii 200),
        description: (string-ascii 1000),
        reward-amount: uint,
        skill-requirements: (string-ascii 200),
        created-timestamp: uint,
        deadline: uint,
        status: uint,
        claimed-by: (optional principal),
        completed-timestamp: (optional uint)
    }
)

;; Milestones & Roadmap
(define-map milestones
    { milestone-id: uint }
    {
        project-id: uint,
        title: (string-ascii 100),
        description: (string-ascii 500),
        target-amount: uint,
        current-amount: uint,
        reward-pool: uint,
        deadline: uint,
        status: uint,
        completed-timestamp: (optional uint)
    }
)

;; Sponsorships
(define-map sponsorships
    { sponsorship-id: uint }
    {
        project-id: uint,
        sponsor: principal,
        tier: uint,
        monthly-amount: uint,
        start-timestamp: uint,
        end-timestamp: uint,
        is-active: bool,
        total-contributed: uint
    }
)

;; One-time Donations
(define-map donations
    { project-id: uint, donor: principal, donation-id: uint }
    {
        amount: uint,
        timestamp: uint,
        message: (string-ascii 200)
    }
)

;; Developer Profiles
(define-map developer-profiles
    { developer: principal }
    {
        username: (string-ascii 50),
        bio: (string-ascii 500),
        github-url: (string-ascii 200),
        skills: (string-ascii 200),
        total-projects: uint,
        total-contributions: uint,
        total-earned: uint,
        reputation-score: uint,
        is-verified: bool
    }
)

;; Sponsor Profiles
(define-map sponsor-profiles
    { sponsor: principal }
    {
        name: (string-ascii 100),
        website: (string-ascii 200),
        total-sponsored: uint,
        total-projects-supported: uint,
        is-verified: bool
    }
)

;; Project Licenses & Usage Rights
(define-map project-licenses
    { project-id: uint, licensee: principal }
    {
        license-type: uint,
        commercial-use: bool,
        fee-paid: uint,
        granted-timestamp: uint,
        expiry-timestamp: (optional uint)
    }
)

;; Developer Balances (for withdrawals)
(define-map developer-balances
    { developer: principal }
    {
        available: uint,
        pending: uint,
        withdrawn: uint
    }
)

;; Project Stars/Favorites
(define-map project-stars
    { project-id: uint, user: principal }
    {
        starred-timestamp: uint,
        is-starred: bool
    }
)

;; Pull Request Rewards
(define-map pr-rewards
    { project-id: uint, pr-id: uint }
    {
        contributor: principal,
        reward-amount: uint,
        description: (string-ascii 500),
        merged-timestamp: uint,
        paid: bool
    }
)

;; Code Quality Metrics
(define-map code-quality-metrics
    { project-id: uint }
    {
        test-coverage: uint,
        code-quality-score: uint,
        security-score: uint,
        documentation-score: uint,
        last-updated: uint
    }
)

;; Usage Analytics
(define-map project-analytics
    { project-id: uint, period: uint }
    {
        downloads: uint,
        api-calls: uint,
        active-users: uint,
        revenue: uint
    }
)

;; Commercial Licenses
(define-map commercial-licenses
    { project-id: uint, company: principal }
    {
        license-fee: uint,
        duration: uint,
        support-included: bool,
        custom-terms: (string-ascii 500),
        issued-timestamp: uint
    }
)

;; Helper Functions

;; Get current timestamp using counter (alternative to block-height)
(define-private (get-current-timestamp)
    (let ((current (var-get timestamp-counter)))
        (var-set timestamp-counter (+ current u1))
        current
    )
)

;; Calculate platform fee
(define-private (calculate-platform-fee (amount uint))
    (/ (* amount (var-get platform-fee-percentage)) u100)
)

;; Calculate net amount after platform fee
(define-private (calculate-net-amount (amount uint))
    (- amount (calculate-platform-fee amount))
)

;; Read-Only Functions

;; Get project details
(define-read-only (get-project-details (project-id uint))
    (map-get? projects { project-id: project-id })
)

;; Get contributor info
(define-read-only (get-contributor-info (project-id uint) (contributor principal))
    (map-get? project-contributors { project-id: project-id, contributor: contributor })
)

;; Get developer profile
(define-read-only (get-developer-profile (developer principal))
    (map-get? developer-profiles { developer: developer })
)

;; Get sponsor profile
(define-read-only (get-sponsor-profile (sponsor principal))
    (map-get? sponsor-profiles { sponsor: sponsor })
)

;; Get bounty details
(define-read-only (get-bounty-details (bounty-id uint))
    (map-get? bounties { bounty-id: bounty-id })
)

;; Get milestone details
(define-read-only (get-milestone-details (milestone-id uint))
    (map-get? milestones { milestone-id: milestone-id })
)

;; Get sponsorship details
(define-read-only (get-sponsorship-details (sponsorship-id uint))
    (map-get? sponsorships { sponsorship-id: sponsorship-id })
)

;; Get developer balance
(define-read-only (get-developer-balance (developer principal))
    (default-to 
        { available: u0, pending: u0, withdrawn: u0 }
        (map-get? developer-balances { developer: developer })
    )
)

;; Check if project is starred
(define-read-only (is-project-starred (project-id uint) (user principal))
    (match (map-get? project-stars { project-id: project-id, user: user })
        star (get is-starred star)
        false
    )
)

;; Get project analytics
(define-read-only (get-project-analytics (project-id uint) (period uint))
    (map-get? project-analytics { project-id: project-id, period: period })
)

;; Get code quality metrics
(define-read-only (get-code-quality (project-id uint))
    (map-get? code-quality-metrics { project-id: project-id })
)

;; Get platform statistics
(define-read-only (get-platform-stats)
    {
        total-projects: (var-get project-counter),
        total-bounties: (var-get bounty-counter),
        total-milestones: (var-get milestone-counter),
        platform-revenue: (var-get total-platform-revenue),
        platform-fee: (var-get platform-fee-percentage)
    }
)

;; Public Functions

;; Register new open source project
(define-public (register-project
    (name (string-ascii 100))
    (description (string-ascii 500))
    (repository-url (string-ascii 200))
    (license-type uint))
    (let
        (
            (new-project-id (+ (var-get project-counter) u1))
            (current-time (get-current-timestamp))
        )
        ;; Validate license type
        (asserts! (<= license-type license-custom) err-invalid-tier)
        
        ;; Create project
        (map-set projects
            { project-id: new-project-id }
            {
                owner: tx-sender,
                name: name,
                description: description,
                repository-url: repository-url,
                license-type: license-type,
                created-timestamp: current-time,
                status: status-active,
                total-contributors: u1,
                total-revenue: u0,
                total-sponsors: u0,
                total-commits: u0,
                stars: u0,
                is-verified: false
            }
        )
        
        ;; Add owner as initial contributor with 100% share
        (map-set project-contributors
            { project-id: new-project-id, contributor: tx-sender }
            {
                role: "owner",
                contribution-count: u0,
                contribution-types: (list),
                revenue-share-percentage: u100,
                total-earned: u0,
                joined-timestamp: current-time,
                is-active: true
            }
        )
        
        ;; Initialize code quality metrics
        (map-set code-quality-metrics
            { project-id: new-project-id }
            {
                test-coverage: u0,
                code-quality-score: u0,
                security-score: u0,
                documentation-score: u0,
                last-updated: current-time
            }
        )
        
        ;; Update developer profile
        (let ((dev-profile (get-developer-profile tx-sender)))
            (match dev-profile
                profile (map-set developer-profiles
                    { developer: tx-sender }
                    (merge profile { 
                        total-projects: (+ (get total-projects profile) u1)
                    })
                )
                ;; Create profile if doesn't exist
                (map-set developer-profiles
                    { developer: tx-sender }
                    {
                        username: "",
                        bio: "",
                        github-url: "",
                        skills: "",
                        total-projects: u1,
                        total-contributions: u0,
                        total-earned: u0,
                        reputation-score: u0,
                        is-verified: false
                    }
                )
            )
        )
        
        ;; Update counter
        (var-set project-counter new-project-id)
        
        (ok new-project-id)
    )
)

;; Add contributor to project
(define-public (add-contributor
    (project-id uint)
    (contributor principal)
    (role (string-ascii 50))
    (revenue-share-percentage uint))
    (let
        (
            (project-data (unwrap! (map-get? projects { project-id: project-id }) err-not-found))
            (current-time (get-current-timestamp))
        )
        ;; Verify caller is project owner
        (asserts! (is-eq tx-sender (get owner project-data)) err-unauthorized)
        
        ;; Validate percentage
        (asserts! (<= revenue-share-percentage u100) err-invalid-percentage)
        
        ;; Check if contributor already exists
        (asserts! (is-none (map-get? project-contributors 
            { project-id: project-id, contributor: contributor })) 
            err-already-exists)
        
        ;; Add contributor
        (map-set project-contributors
            { project-id: project-id, contributor: contributor }
            {
                role: role,
                contribution-count: u0,
                contribution-types: (list),
                revenue-share-percentage: revenue-share-percentage,
                total-earned: u0,
                joined-timestamp: current-time,
                is-active: true
            }
        )
        
        ;; Update project stats
        (map-set projects
            { project-id: project-id }
            (merge project-data {
                total-contributors: (+ (get total-contributors project-data) u1)
            })
        )
        
        (ok true)
    )
)

;; Create bounty for specific task
(define-public (create-bounty
    (project-id uint)
    (title (string-ascii 200))
    (description (string-ascii 1000))
    (reward-amount uint)
    (skill-requirements (string-ascii 200))
    (deadline uint))
    (let
        (
            (project-data (unwrap! (map-get? projects { project-id: project-id }) err-not-found))
            (new-bounty-id (+ (var-get bounty-counter) u1))
            (current-time (get-current-timestamp))
        )
        ;; Verify caller is project owner or contributor
        (asserts! (or 
            (is-eq tx-sender (get owner project-data))
            (is-some (map-get? project-contributors 
                { project-id: project-id, contributor: tx-sender })))
            err-unauthorized)
        
        ;; Validate amount
        (asserts! (> reward-amount u0) err-invalid-amount)
        
        ;; Create bounty
        (map-set bounties
            { bounty-id: new-bounty-id }
            {
                project-id: project-id,
                creator: tx-sender,
                title: title,
                description: description,
                reward-amount: reward-amount,
                skill-requirements: skill-requirements,
                created-timestamp: current-time,
                deadline: deadline,
                status: status-active,
                claimed-by: none,
                completed-timestamp: none
            }
        )
        
        ;; Update counter
        (var-set bounty-counter new-bounty-id)
        
        (ok new-bounty-id)
    )
)

;; Claim bounty
(define-public (claim-bounty (bounty-id uint))
    (let
        (
            (bounty-data (unwrap! (map-get? bounties { bounty-id: bounty-id }) err-not-found))
        )
        ;; Check bounty is still active
        (asserts! (is-eq (get status bounty-data) status-active) err-project-inactive)
        
        ;; Check not already claimed
        (asserts! (is-none (get claimed-by bounty-data)) err-bounty-claimed)
        
        ;; Claim bounty
        (map-set bounties
            { bounty-id: bounty-id }
            (merge bounty-data {
                claimed-by: (some tx-sender),
                status: status-paused
            })
        )
        
        (ok true)
    )
)

;; Complete bounty and receive reward
(define-public (complete-bounty (bounty-id uint))
    (let
        (
            (bounty-data (unwrap! (map-get? bounties { bounty-id: bounty-id }) err-not-found))
            (project-data (unwrap! (map-get? projects 
                { project-id: (get project-id bounty-data) }) err-not-found))
            (current-time (get-current-timestamp))
            (reward-amount (get reward-amount bounty-data))
            (platform-fee (calculate-platform-fee reward-amount))
            (net-reward (calculate-net-amount reward-amount))
        )
        ;; Verify caller is project owner (approving completion)
        (asserts! (is-eq tx-sender (get owner project-data)) err-unauthorized)
        
        ;; Verify bounty was claimed
        (asserts! (is-some (get claimed-by bounty-data)) err-not-found)
        
        ;; Get claimer
        (let ((claimer (unwrap! (get claimed-by bounty-data) err-not-found)))
            ;; Update bounty status
            (map-set bounties
                { bounty-id: bounty-id }
                (merge bounty-data {
                    status: status-archived,
                    completed-timestamp: (some current-time)
                })
            )
            
            ;; Add platform fee
            (var-set total-platform-revenue 
                (+ (var-get total-platform-revenue) platform-fee))
            
            ;; Credit reward to claimer
            (let ((claimer-balance (get-developer-balance claimer)))
                (map-set developer-balances
                    { developer: claimer }
                    {
                        available: (+ (get available claimer-balance) net-reward),
                        pending: (get pending claimer-balance),
                        withdrawn: (get withdrawn claimer-balance)
                    }
                )
            )
            
            ;; Update developer profile
            (let ((dev-profile (get-developer-profile claimer)))
                (match dev-profile
                    profile (map-set developer-profiles
                        { developer: claimer }
                        (merge profile {
                            total-contributions: (+ (get total-contributions profile) u1),
                            total-earned: (+ (get total-earned profile) net-reward),
                            reputation-score: (+ (get reputation-score profile) u10)
                        })
                    )
                    ;; Create profile if doesn't exist
                    (map-set developer-profiles
                        { developer: claimer }
                        {
                            username: "",
                            bio: "",
                            github-url: "",
                            skills: "",
                            total-projects: u0,
                            total-contributions: u1,
                            total-earned: net-reward,
                            reputation-score: u10,
                            is-verified: false
                        }
                    )
                )
            )
            
            (ok true)
        )
    )
)

;; Create milestone
(define-public (create-milestone
    (project-id uint)
    (title (string-ascii 100))
    (description (string-ascii 500))
    (target-amount uint)
    (reward-pool uint)
    (deadline uint))
    (let
        (
            (project-data (unwrap! (map-get? projects { project-id: project-id }) err-not-found))
            (new-milestone-id (+ (var-get milestone-counter) u1))
        )
        ;; Verify caller is project owner
        (asserts! (is-eq tx-sender (get owner project-data)) err-unauthorized)
        
        ;; Validate amounts
        (asserts! (> target-amount u0) err-invalid-amount)
        (asserts! (> reward-pool u0) err-invalid-amount)
        
        ;; Create milestone
        (map-set milestones
            { milestone-id: new-milestone-id }
            {
                project-id: project-id,
                title: title,
                description: description,
                target-amount: target-amount,
                current-amount: u0,
                reward-pool: reward-pool,
                deadline: deadline,
                status: status-active,
                completed-timestamp: none
            }
        )
        
        ;; Update counter
        (var-set milestone-counter new-milestone-id)
        
        (ok new-milestone-id)
    )
)

;; Sponsor project (recurring)
(define-public (sponsor-project
    (project-id uint)
    (tier uint)
    (monthly-amount uint)
    (duration uint))
    (let
        (
            (project-data (unwrap! (map-get? projects { project-id: project-id }) err-not-found))
            (new-sponsorship-id (+ (var-get sponsorship-counter) u1))
            (current-time (get-current-timestamp))
        )
        ;; Validate tier
        (asserts! (and (>= tier tier-supporter) (<= tier tier-patron)) err-invalid-tier)
        
        ;; Validate amount
        (asserts! (> monthly-amount u0) err-invalid-amount)
        
        ;; Create sponsorship
        (map-set sponsorships
            { sponsorship-id: new-sponsorship-id }
            {
                project-id: project-id,
                sponsor: tx-sender,
                tier: tier,
                monthly-amount: monthly-amount,
                start-timestamp: current-time,
                end-timestamp: (+ current-time duration),
                is-active: true,
                total-contributed: u0
            }
        )
        
        ;; Update project stats
        (map-set projects
            { project-id: project-id }
            (merge project-data {
                total-sponsors: (+ (get total-sponsors project-data) u1)
            })
        )
        
        ;; Update sponsor profile
        (let ((sponsor-profile (get-sponsor-profile tx-sender)))
            (match sponsor-profile
                profile (map-set sponsor-profiles
                    { sponsor: tx-sender }
                    (merge profile {
                        total-projects-supported: (+ (get total-projects-supported profile) u1)
                    })
                )
                ;; Create profile
                (map-set sponsor-profiles
                    { sponsor: tx-sender }
                    {
                        name: "",
                        website: "",
                        total-sponsored: u0,
                        total-projects-supported: u1,
                        is-verified: false
                    }
                )
            )
        )
        
        ;; Update counter
        (var-set sponsorship-counter new-sponsorship-id)
        
        (ok new-sponsorship-id)
    )
)

;; Process sponsorship payment
(define-public (process-sponsorship-payment (sponsorship-id uint))
    (let
        (
            (sponsorship-data (unwrap! (map-get? sponsorships 
                { sponsorship-id: sponsorship-id }) err-not-found))
            (project-data (unwrap! (map-get? projects 
                { project-id: (get project-id sponsorship-data) }) err-not-found))
            (payment-amount (get monthly-amount sponsorship-data))
            (platform-fee (calculate-platform-fee payment-amount))
            (net-amount (calculate-net-amount payment-amount))
        )
        ;; Verify sponsorship is active
        (asserts! (get is-active sponsorship-data) err-project-inactive)
        
        ;; Add platform fee
        (var-set total-platform-revenue 
            (+ (var-get total-platform-revenue) platform-fee))
        
        ;; Update sponsorship total
        (map-set sponsorships
            { sponsorship-id: sponsorship-id }
            (merge sponsorship-data {
                total-contributed: (+ (get total-contributed sponsorship-data) payment-amount)
            })
        )
        
        ;; Update project revenue
        (map-set projects
            { project-id: (get project-id sponsorship-data) }
            (merge project-data {
                total-revenue: (+ (get total-revenue project-data) payment-amount)
            })
        )
        
        ;; Distribute to contributors
        (try! (distribute-project-revenue (get project-id sponsorship-data) net-amount))
        
        (ok true)
    )
)

;; One-time donation
(define-public (donate-to-project
    (project-id uint)
    (amount uint)
    (message (string-ascii 200)))
    (let
        (
            (project-data (unwrap! (map-get? projects { project-id: project-id }) err-not-found))
            (current-time (get-current-timestamp))
            (donation-id (get total-revenue project-data))
            (platform-fee (calculate-platform-fee amount))
            (net-amount (calculate-net-amount amount))
        )
        ;; Validate amount
        (asserts! (> amount u0) err-invalid-amount)
        
        ;; Record donation
        (map-set donations
            { project-id: project-id, donor: tx-sender, donation-id: donation-id }
            {
                amount: amount,
                timestamp: current-time,
                message: message
            }
        )
        
        ;; Add platform fee
        (var-set total-platform-revenue 
            (+ (var-get total-platform-revenue) platform-fee))
        
        ;; Update project revenue
        (map-set projects
            { project-id: project-id }
            (merge project-data {
                total-revenue: (+ (get total-revenue project-data) amount)
            })
        )
        
        ;; Distribute to contributors
        (try! (distribute-project-revenue project-id net-amount))
        
        (ok true)
    )
)

;; Distribute revenue to project contributors based on shares
(define-private (distribute-project-revenue (project-id uint) (amount uint))
    (let
        (
            (project-data (unwrap! (map-get? projects { project-id: project-id }) err-not-found))
            (owner (get owner project-data))
            (owner-contrib (unwrap! (map-get? project-contributors 
                { project-id: project-id, contributor: owner }) err-not-found))
        )
        ;; Calculate owner's share
        (let
            (
                (owner-share (/ (* amount (get revenue-share-percentage owner-contrib)) u100))
                (owner-balance (get-developer-balance owner))
            )
            ;; Credit owner
            (map-set developer-balances
                { developer: owner }
                {
                    available: (+ (get available owner-balance) owner-share),
                    pending: (get pending owner-balance),
                    withdrawn: (get withdrawn owner-balance)
                }
            )
            
            ;; Update contributor earnings
            (map-set project-contributors
                { project-id: project-id, contributor: owner }
                (merge owner-contrib {
                    total-earned: (+ (get total-earned owner-contrib) owner-share)
                })
            )
            
            ;; Update developer profile
            (let ((dev-profile (unwrap! (get-developer-profile owner) err-not-found)))
                (map-set developer-profiles
                    { developer: owner }
                    (merge dev-profile {
                        total-earned: (+ (get total-earned dev-profile) owner-share)
                    })
                )
            )
            
            (ok true)
        )
    )
)

;; Record contribution
(define-public (record-contribution
    (project-id uint)
    (contributor principal)
    (contribution-type uint))
    (let
        (
            (project-data (unwrap! (map-get? projects { project-id: project-id }) err-not-found))
            (contrib-data (unwrap! (map-get? project-contributors 
                { project-id: project-id, contributor: contributor }) err-not-found))
        )
        ;; Verify caller is project owner
        (asserts! (is-eq tx-sender (get owner project-data)) err-unauthorized)
        
        ;; Update contribution count
        (map-set project-contributors
            { project-id: project-id, contributor: contributor }
            (merge contrib-data {
                contribution-count: (+ (get contribution-count contrib-data) u1)
            })
        )
        
        ;; Update project commits
        (map-set projects
            { project-id: project-id }
            (merge project-data {
                total-commits: (+ (get total-commits project-data) u1)
            })
        )
        
        ;; Update developer profile
        (let ((dev-profile (unwrap! (get-developer-profile contributor) err-not-found)))
            (map-set developer-profiles
                { developer: contributor }
                (merge dev-profile {
                    total-contributions: (+ (get total-contributions dev-profile) u1),
                    reputation-score: (+ (get reputation-score dev-profile) u5)
                })
            )
        )
        
        (ok true)
    )
)

;; Star/favorite project
(define-public (toggle-star (project-id uint))
    (let
        (
            (project-data (unwrap! (map-get? projects { project-id: project-id }) err-not-found))
            (current-time (get-current-timestamp))
            (existing-star (map-get? project-stars { project-id: project-id, user: tx-sender }))
        )
        (match existing-star
            star
            (let
                (
                    (new-starred-status (not (get is-starred star)))
                )
                ;; Toggle star
                (map-set project-stars
                    { project-id: project-id, user: tx-sender }
                    {
                        starred-timestamp: (get starred-timestamp star),
                        is-starred: new-starred-status
                    }
                )
                
                ;; Update project stars count
                (map-set projects
                    { project-id: project-id }
                    (merge project-data {
                        stars: (if new-starred-status
                            (+ (get stars project-data) u1)
                            (- (get stars project-data) u1)
                        )
                    })
                )
                (ok true)
            )
            ;; Create new star
            (begin
                (map-set project-stars
                    { project-id: project-id, user: tx-sender }
                    {
                        starred-timestamp: current-time,
                        is-starred: true
                    }
                )
                
                (map-set projects
                    { project-id: project-id }
                    (merge project-data {
                        stars: (+ (get stars project-data) u1)
                    })
                )
                (ok true)
            )
        )
    )
)

;; Withdraw developer earnings
(define-public (withdraw-earnings (amount uint))
    (let
        (
            (balance (get-developer-balance tx-sender))
        )
        (asserts! (> amount u0) err-invalid-amount)
        (asserts! (<= amount (get available balance)) err-insufficient-balance)
        
        ;; Update balance
        (map-set developer-balances
            { developer: tx-sender }
            {
                available: (- (get available balance) amount),
                pending: (get pending balance),
                withdrawn: (+ (get withdrawn balance) amount)
            }
        )
        
        ;; In production, transfer STX here
        (ok true)
    )
)

;; Update developer profile
(define-public (update-developer-profile
    (username (string-ascii 50))
    (bio (string-ascii 500))
    (github-url (string-ascii 200))
    (skills (string-ascii 200)))
    (let
        (
            (existing-profile (get-developer-profile tx-sender))
        )
        (match existing-profile
            profile
            (map-set developer-profiles
                { developer: tx-sender }
                (merge profile {
                    username: username,
                    bio: bio,
                    github-url: github-url,
                    skills: skills
                })
            )
            ;; Create new profile
            (map-set developer-profiles
                { developer: tx-sender }
                {
                    username: username,
                    bio: bio,
                    github-url: github-url,
                    skills: skills,
                    total-projects: u0,
                    total-contributions: u0,
                    total-earned: u0,
                    reputation-score: u0,
                    is-verified: false
                }
            )
        )
        (ok true)
    )
)

;; Update sponsor profile
(define-public (update-sponsor-profile
    (name (string-ascii 100))
    (website (string-ascii 200)))
    (let
        (
            (existing-profile (get-sponsor-profile tx-sender))
        )
        (match existing-profile
            profile
            (map-set sponsor-profiles
                { sponsor: tx-sender }
                (merge profile {
                    name: name,
                    website: website
                })
            )
            ;; Create new profile
            (map-set sponsor-profiles
                { sponsor: tx-sender }
                {
                    name: name,
                    website: website,
                    total-sponsored: u0,
                    total-projects-supported: u0,
                    is-verified: false
                }
            )
        )
        (ok true)
    )
)

;; Update project status
(define-public (update-project-status (project-id uint) (new-status uint))
    (let
        (
            (project-data (unwrap! (map-get? projects { project-id: project-id }) err-not-found))
        )
        (asserts! (is-eq tx-sender (get owner project-data)) err-unauthorized)
        
        (map-set projects
            { project-id: project-id }
            (merge project-data { status: new-status })
        )
        
        (ok true)
    )
)

;; Update code quality metrics
(define-public (update-code-quality
    (project-id uint)
    (test-coverage uint)
    (code-quality-score uint)
    (security-score uint)
    (documentation-score uint))
    (let
        (
            (project-data (unwrap! (map-get? projects { project-id: project-id }) err-not-found))
            (current-time (get-current-timestamp))
        )
        (asserts! (is-eq tx-sender (get owner project-data)) err-unauthorized)
        
        ;; Validate scores (0-100)
        (asserts! (and (<= test-coverage u100) 
                      (<= code-quality-score u100)
                      (<= security-score u100)
                      (<= documentation-score u100))
                  err-invalid-percentage)
        
        (map-set code-quality-metrics
            { project-id: project-id }
            {
                test-coverage: test-coverage,
                code-quality-score: code-quality-score,
                security-score: security-score,
                documentation-score: documentation-score,
                last-updated: current-time
            }
        )
        
        (ok true)
    )
)

;; Update project analytics
(define-public (update-project-analytics
    (project-id uint)
    (period uint)
    (downloads uint)
    (api-calls uint)
    (active-users uint)
    (revenue uint))
    (let
        (
            (project-data (unwrap! (map-get? projects { project-id: project-id }) err-not-found))
        )
        (asserts! (is-eq tx-sender (get owner project-data)) err-unauthorized)
        
        (map-set project-analytics
            { project-id: project-id, period: period }
            {
                downloads: downloads,
                api-calls: api-calls,
                active-users: active-users,
                revenue: revenue
            }
        )
        
        (ok true)
    )
)

;; Issue commercial license
(define-public (issue-commercial-license
    (project-id uint)
    (company principal)
    (license-fee uint)
    (duration uint)
    (support-included bool)
    (custom-terms (string-ascii 500)))
    (let
        (
            (project-data (unwrap! (map-get? projects { project-id: project-id }) err-not-found))
            (current-time (get-current-timestamp))
            (platform-fee (calculate-platform-fee license-fee))
            (net-amount (calculate-net-amount license-fee))
        )
        (asserts! (is-eq tx-sender (get owner project-data)) err-unauthorized)
        (asserts! (> license-fee u0) err-invalid-amount)
        
        ;; Record commercial license
        (map-set commercial-licenses
            { project-id: project-id, company: company }
            {
                license-fee: license-fee,
                duration: duration,
                support-included: support-included,
                custom-terms: custom-terms,
                issued-timestamp: current-time
            }
        )
        
        ;; Add platform fee
        (var-set total-platform-revenue 
            (+ (var-get total-platform-revenue) platform-fee))
        
        ;; Update project revenue
        (map-set projects
            { project-id: project-id }
            (merge project-data {
                total-revenue: (+ (get total-revenue project-data) license-fee)
            })
        )
        
        ;; Distribute to contributors
        (try! (distribute-project-revenue project-id net-amount))
        
        (ok true)
    )
)

;; Admin function: Verify project
(define-public (verify-project (project-id uint))
    (let
        (
            (project-data (unwrap! (map-get? projects { project-id: project-id }) err-not-found))
        )
        (asserts! (is-eq tx-sender contract-owner) err-owner-only)
        
        (map-set projects
            { project-id: project-id }
            (merge project-data { is-verified: true })
        )
        
        (ok true)
    )
)

;; Admin function: Verify developer
(define-public (verify-developer (developer principal))
    (let
        (
            (dev-profile (unwrap! (get-developer-profile developer) err-not-found))
        )
        (asserts! (is-eq tx-sender contract-owner) err-owner-only)
        
        (map-set developer-profiles
            { developer: developer }
            (merge dev-profile { is-verified: true })
        )
        
        (ok true)
    )
)

;; Admin function: Update platform fee
(define-public (update-platform-fee (new-fee uint))
    (begin
        (asserts! (is-eq tx-sender contract-owner) err-owner-only)
        (asserts! (<= new-fee u20) err-invalid-percentage)
        
        (var-set platform-fee-percentage new-fee)
        (ok true)
    )
)
