;; CodeRoyalty Test Suite
;; Comprehensive tests for open source monetization and developer rewards

;; Test constants
(define-constant test-owner tx-sender)
(define-constant test-developer-1 'ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM)
(define-constant test-developer-2 'ST1SJ3DTE5DN7X54YDH5D64R3BCB6A2AG2ZQ8YPD5)
(define-constant test-sponsor 'ST2CY5V39NHDPWSXMW9QDT3HC3GD6Q6XX4CFRK9AG)

;; Test 1: Register project
(define-public (test-register-project)
    (let
        (
            (result (contract-call? .coderoyalty register-project
                "AwesomeLib"
                "A powerful open source library for blockchain development"
                "https://github.com/user/awesomelib"
                u1
            ))
        )
        (print { test: "register-project", result: result })
        result
    )
)

;; Test 2: Get project details
(define-public (test-get-project-details)
    (let
        (
            (project-details (contract-call? .coderoyalty get-project-details u1))
        )
        (print { test: "get-project-details", result: project-details })
        (ok project-details)
    )
)

;; Test 3: Update developer profile
(define-public (test-update-developer-profile)
    (let
        (
            (result (contract-call? .coderoyalty update-developer-profile
                "john_dev"
                "Full-stack blockchain developer"
                "https://github.com/johndev"
                "Clarity, JavaScript, Rust"
            ))
        )
        (print { test: "update-developer-profile", result: result })
        result
    )
)

;; Test 4: Get developer profile
(define-public (test-get-developer-profile)
    (let
        (
            (profile (contract-call? .coderoyalty get-developer-profile tx-sender))
        )
        (print { test: "get-developer-profile", result: profile })
        (ok profile)
    )
)

;; Test 5: Add contributor
(define-public (test-add-contributor)
    (let
        (
            (result (contract-call? .coderoyalty add-contributor
                u1
                test-developer-1
                "backend-developer"
                u30
            ))
        )
        (print { test: "add-contributor", result: result })
        result
    )
)

;; Test 6: Get contributor info
(define-public (test-get-contributor-info)
    (let
        (
            (info (contract-call? .coderoyalty get-contributor-info u1 test-developer-1))
        )
        (print { test: "get-contributor-info", result: info })
        (ok info)
    )
)

;; Test 7: Create bounty
(define-public (test-create-bounty)
    (let
        (
            (result (contract-call? .coderoyalty create-bounty
                u1
                "Fix critical bug in authentication"
                "There's a security vulnerability in the auth module that needs immediate attention"
                u5000
                "Security, Authentication, Clarity"
                u100
            ))
        )
        (print { test: "create-bounty", result: result })
        result
    )
)

;; Test 8: Get bounty details
(define-public (test-get-bounty-details)
    (let
        (
            (bounty-details (contract-call? .coderoyalty get-bounty-details u1))
        )
        (print { test: "get-bounty-details", result: bounty-details })
        (ok bounty-details)
    )
)

;; Test 9: Claim bounty
(define-public (test-claim-bounty)
    (let
        (
            (result (contract-call? .coderoyalty claim-bounty u1))
        )
        (print { test: "claim-bounty", result: result })
        result
    )
)

;; Test 10: Create milestone
(define-public (test-create-milestone)
    (let
        (
            (result (contract-call? .coderoyalty create-milestone
                u1
                "Version 2.0 Release"
                "Complete redesign with new features"
                u50000
                u10000
                u200
            ))
        )
        (print { test: "create-milestone", result: result })
        result
    )
)

;; Test 11: Get milestone details
(define-public (test-get-milestone-details)
    (let
        (
            (milestone-details (contract-call? .coderoyalty get-milestone-details u1))
        )
        (print { test: "get-milestone-details", result: milestone-details })
        (ok milestone-details)
    )
)

;; Test 12: Sponsor project
(define-public (test-sponsor-project)
    (let
        (
            (result (contract-call? .coderoyalty sponsor-project
                u1
                u3
                u1000
                u365
            ))
        )
        (print { test: "sponsor-project", result: result })
        result
    )
)

;; Test 13: Get sponsorship details
(define-public (test-get-sponsorship-details)
    (let
        (
            (sponsorship-details (contract-call? .coderoyalty get-sponsorship-details u1))
        )
        (print { test: "get-sponsorship-details", result: sponsorship-details })
        (ok sponsorship-details)
    )
)

;; Test 14: Process sponsorship payment
(define-public (test-process-sponsorship-payment)
    (let
        (
            (result (contract-call? .coderoyalty process-sponsorship-payment u1))
        )
        (print { test: "process-sponsorship-payment", result: result })
        result
    )
)

;; Test 15: Donate to project
(define-public (test-donate-to-project)
    (let
        (
            (result (contract-call? .coderoyalty donate-to-project
                u1
                u2000
                "Great work! Keep it up!"
            ))
        )
        (print { test: "donate-to-project", result: result })
        result
    )
)

;; Test 16: Record contribution
(define-public (test-record-contribution)
    (let
        (
            (result (contract-call? .coderoyalty record-contribution
                u1
                test-developer-1
                u1
            ))
        )
        (print { test: "record-contribution", result: result })
        result
    )
)

;; Test 17: Toggle star
(define-public (test-toggle-star)
    (let
        (
            (result (contract-call? .coderoyalty toggle-star u1))
        )
        (print { test: "toggle-star", result: result })
        result
    )
)

;; Test 18: Check if starred
(define-public (test-is-project-starred)
    (let
        (
            (is-starred (contract-call? .coderoyalty is-project-starred u1 tx-sender))
        )
        (print { test: "is-project-starred", result: is-starred })
        (ok is-starred)
    )
)

;; Test 19: Get developer balance
(define-public (test-get-developer-balance)
    (let
        (
            (balance (contract-call? .coderoyalty get-developer-balance tx-sender))
        )
        (print { test: "get-developer-balance", result: balance })
        (ok balance)
    )
)

;; Test 20: Update sponsor profile
(define-public (test-update-sponsor-profile)
    (let
        (
            (result (contract-call? .coderoyalty update-sponsor-profile
                "TechCorp Inc"
                "https://techcorp.example.com"
            ))
        )
        (print { test: "update-sponsor-profile", result: result })
        result
    )
)

;; Test 21: Get sponsor profile
(define-public (test-get-sponsor-profile)
    (let
        (
            (profile (contract-call? .coderoyalty get-sponsor-profile tx-sender))
        )
        (print { test: "get-sponsor-profile", result: profile })
        (ok profile)
    )
)

;; Test 22: Update project status
(define-public (test-update-project-status)
    (let
        (
            (result (contract-call? .coderoyalty update-project-status u1 u1))
        )
        (print { test: "update-project-status", result: result })
        result
    )
)

;; Test 23: Update code quality
(define-public (test-update-code-quality)
    (let
        (
            (result (contract-call? .coderoyalty update-code-quality
                u1
                u85
                u90
                u88
                u92
            ))
        )
        (print { test: "update-code-quality", result: result })
        result
    )
)

;; Test 24: Get code quality
(define-public (test-get-code-quality)
    (let
        (
            (quality (contract-call? .coderoyalty get-code-quality u1))
        )
        (print { test: "get-code-quality", result: quality })
        (ok quality)
    )
)

;; Test 25: Update project analytics
(define-public (test-update-project-analytics)
    (let
        (
            (result (contract-call? .coderoyalty update-project-analytics
                u1
                u1
                u1500
                u5000
                u250
                u3000
            ))
        )
        (print { test: "update-project-analytics", result: result })
        result
    )
)

;; Test 26: Get project analytics
(define-public (test-get-project-analytics)
    (let
        (
            (analytics (contract-call? .coderoyalty get-project-analytics u1 u1))
        )
        (print { test: "get-project-analytics", result: analytics })
        (ok analytics)
    )
)

;; Test 27: Issue commercial license
(define-public (test-issue-commercial-license)
    (let
        (
            (result (contract-call? .coderoyalty issue-commercial-license
                u1
                test-sponsor
                u25000
                u365
                true
                "Unlimited use for internal projects with priority support"
            ))
        )
        (print { test: "issue-commercial-license", result: result })
        result
    )
)

;; Test 28: Complete bounty
(define-public (test-complete-bounty)
    (let
        (
            (result (contract-call? .coderoyalty complete-bounty u1))
        )
        (print { test: "complete-bounty", result: result })
        result
    )
)

;; Test 29: Withdraw earnings
(define-public (test-withdraw-earnings)
    (let
        (
            (result (contract-call? .coderoyalty withdraw-earnings u100))
        )
        (print { test: "withdraw-earnings", result: result })
        result
    )
)

;; Test 30: Get platform stats
(define-public (test-get-platform-stats)
    (let
        (
            (stats (contract-call? .coderoyalty get-platform-stats))
        )
        (print { test: "get-platform-stats", result: stats })
        (ok stats)
    )
)

;; Run all tests
(define-public (run-all-tests)
    (begin
        (print "=== Starting CodeRoyalty Platform Tests ===")
        
        (print "Test 1: Register Project")
        (unwrap-panic (test-register-project))
        
        (print "Test 2: Get Project Details")
        (unwrap-panic (test-get-project-details))
        
        (print "Test 3: Update Developer Profile")
        (unwrap-panic (test-update-developer-profile))
        
        (print "Test 4: Get Developer Profile")
        (unwrap-panic (test-get-developer-profile))
        
        (print "Test 5: Add Contributor")
        (unwrap-panic (test-add-contributor))
        
        (print "Test 6: Get Contributor Info")
        (unwrap-panic (test-get-contributor-info))
        
        (print "Test 7: Create Bounty")
        (unwrap-panic (test-create-bounty))
        
        (print "Test 8: Get Bounty Details")
        (unwrap-panic (test-get-bounty-details))
        
        (print "Test 9: Claim Bounty")
        (unwrap-panic (test-claim-bounty))
        
        (print "Test 10: Create Milestone")
        (unwrap-panic (test-create-milestone))
        
        (print "Test 11: Get Milestone Details")
        (unwrap-panic (test-get-milestone-details))
        
        (print "Test 12: Sponsor Project")
        (unwrap-panic (test-sponsor-project))
        
        (print "Test 13: Get Sponsorship Details")
        (unwrap-panic (test-get-sponsorship-details))
        
        (print "Test 14: Process Sponsorship Payment")
        (unwrap-panic (test-process-sponsorship-payment))
        
        (print "Test 15: Donate to Project")
        (unwrap-panic (test-donate-to-project))
        
        (print "Test 16: Record Contribution")
        (unwrap-panic (test-record-contribution))
        
        (print "Test 17: Toggle Star")
        (unwrap-panic (test-toggle-star))
        
        (print "Test 18: Check if Starred")
        (unwrap-panic (test-is-project-starred))
        
        (print "Test 19: Get Developer Balance")
        (unwrap-panic (test-get-developer-balance))
        
        (print "Test 20: Update Sponsor Profile")
        (unwrap-panic (test-update-sponsor-profile))
        
        (print "Test 21: Get Sponsor Profile")
        (unwrap-panic (test-get-sponsor-profile))
        
        (print "Test 22: Update Project Status")
        (unwrap-panic (test-update-project-status))
        
        (print "Test 23: Update Code Quality")
        (unwrap-panic (test-update-code-quality))
        
        (print "Test 24: Get Code Quality")
        (unwrap-panic (test-get-code-quality))
        
        (print "Test 25: Update Project Analytics")
        (unwrap-panic (test-update-project-analytics))
        
        (print "Test 26: Get Project Analytics")
        (unwrap-panic (test-get-project-analytics))
        
        (print "Test 27: Issue Commercial License")
        (unwrap-panic (test-issue-commercial-license))
        
        (print "Test 28: Complete Bounty")
        (unwrap-panic (test-complete-bounty))
        
        (print "Test 29: Withdraw Earnings")
        (unwrap-panic (test-withdraw-earnings))
        
        (print "Test 30: Get Platform Stats")
        (unwrap-panic (test-get-platform-stats))
        
        (print "=== All Tests Completed Successfully ===")
        (ok true)
    )
)

;; Quick smoke test
(define-public (run-smoke-test)
    (begin
        (print "=== Running Smoke Test ===")
        
        (print "1. Register project")
        (unwrap-panic (test-register-project))
        
        (print "2. Add contributor")
        (unwrap-panic (test-add-contributor))
        
        (print "3. Create bounty")
        (unwrap-panic (test-create-bounty))
        
        (print "4. Donate to project")
        (unwrap-panic (test-donate-to-project))
        
        (print "5. Star project")
        (unwrap-panic (test-toggle-star))
        
        (print "=== Smoke Test Passed ===")
        (ok true)
    )
)
