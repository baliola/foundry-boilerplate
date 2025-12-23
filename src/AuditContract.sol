// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract AuditContract {
    // Structure to store audit information
    struct AuditRecord {
        string auditor;
        string description;
        uint256 timestamp;
        bool completed;
    }

    // Mapping to store audit records by ID
    mapping(uint256 => AuditRecord) private audits;

    // Counter to track the number of audits
    uint256 private auditCount;

    // Event emitted when a new audit is created
    event AuditCreated(
        uint256 indexed auditId,
        string auditor,
        uint256 timestamp
    );

    // Event emitted when an audit is updated
    event AuditUpdated(uint256 indexed auditId, bool completed);

    // Function to create a new audit record
    function createAudit(
        string memory _auditor,
        string memory _description
    ) public returns (uint256) {
        auditCount++;

        audits[auditCount] = AuditRecord({
            auditor: _auditor,
            description: _description,
            timestamp: block.timestamp,
            completed: false
        });

        emit AuditCreated(auditCount, _auditor, block.timestamp);

        return auditCount;
    }

    // Function to get an audit record
    function getAudit(
        uint256 _auditId
    )
        public
        view
        returns (
            string memory auditor,
            string memory description,
            uint256 timestamp,
            bool completed
        )
    {
        require(_auditId > 0 && _auditId <= auditCount, "Audit does not exist");

        AuditRecord memory audit = audits[_auditId];

        return (
            audit.auditor,
            audit.description,
            audit.timestamp,
            audit.completed
        );
    }

    // Function to mark an audit as completed
    function completeAudit(uint256 _auditId) public {
        require(_auditId > 0 && _auditId <= auditCount, "Audit does not exist");

        audits[_auditId].completed = true;

        emit AuditUpdated(_auditId, true);
    }

    // Function to get the total number of audits
    function getTotalAudits() public view returns (uint256) {
        return auditCount;
    }
}
