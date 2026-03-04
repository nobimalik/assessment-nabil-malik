# assessment-nabil-malik
The pain point is always abut Backups and DR - hence I've chosen to submit the Scenario#4 as my solution answer :)
so let's do this!

Thank you team cloudfoundation for this design

A few notes:
1. selection_tag used to ensure only specific resources incur backup costs, preventing over billing.
2. aws_backup_vault_lock_configuration for WORM protection.
3. Different destination vault in a separate AWS Account (Ireland), providing physical and logical separation of backup data