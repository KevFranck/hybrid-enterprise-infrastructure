# Active Directory Organizational Units

## Objective

Implement a structured Active Directory hierarchy to simplify resource management, administrative delegation, and Group Policy deployment.

## Organizational Structure

| Organizational Unit | Purpose                             |
| ------------------- | ----------------------------------- |
| NexaCorp            | Main enterprise organizational unit |
| Users               | Employee accounts                   |
| IT                  | Information Technology department   |
| Finance             | Finance department                  |
| HR                  | Human Resources department          |
| Sales               | Sales department                    |
| Management          | Management department               |
| Workstations        | Employee computers                  |
| Servers             | Member servers                      |
| Groups              | Security groups                     |
| Admins              | Dedicated administrative accounts   |
| Service Accounts    | Application and service identities  |

## Implementation

The root organizational unit was created using Active Directory Users and Computers (ADUC).

The remaining organizational units were provisioned using PowerShell automation.

[PowerShell deployment script](../scripts/create-ous.ps1)

## Design Rationale

- Separate users, computers, servers, and administrative accounts.
- Organize employee accounts by department.
- Simplify Group Policy targeting.
- Support delegated administration.
- Protect organizational units against accidental deletion.
- Preserve the default Domain Controllers organizational unit.

## Validation

The organizational unit hierarchy was verified using Get-ADOrganizationalUnit and Active Directory Users and Computers.

| Validation                        | Result  |
| --------------------------------- | ------- |
| Custom organizational units       | 12      |
| Departmental organizational units | 5       |
| Accidental deletion protection    | Enabled |

## Next Steps

Create departmental security groups and automate employee account provisioning.
