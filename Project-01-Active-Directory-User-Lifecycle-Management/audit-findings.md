# IAM-REV-001 | 12 December 2026

I compared the five rows visible in screenshot 09 with the expected assignments from the simulated requests. All five matched on department, enabled status and reported direct memberships.

- John’s Operations membership replaced Finance. Moving the OU alone would have left the old group assignment in place.
- Angela’s two Finance groups were intentional under the simulated manager request. A real review should check whether nesting makes either assignment redundant.
- Mark retained his historical department while disabled. The report excludes the primary group. Screenshot 08b separately confirms Domain Users remained.
- Maria and Carlo each retained the employee group and their assigned departmental group.

The review covers direct AD memberships. It does not establish effective file permissions, nested access, application entitlements or session termination. A follow-up review should test resource access with a standard account and reconcile application sessions separately.
