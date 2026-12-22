# SMARTEJ 11 — launch readiness checklist

This checklist distinguishes a working preview from a safe public product.

## A. Demo verification
- [ ] Open the Pages site on Android Chrome and confirm it renders.
- [ ] Switch Cricket / Football / Kabaddi.
- [ ] Select players and verify the credit budget cannot go below zero.
- [ ] Save a complete team with different captain and vice-captain.
- [ ] Reload the page; verify saved teams remain on the same browser.
- [ ] Load and delete a saved team.
- [ ] Open AI Fan Arena and confirm every challenge is labelled sample/demo.
- [ ] Test airplane-mode fallback after first successful load.
- [ ] Check small-screen layout, keyboard focus and screen-reader labels.

## B. Backend (not yet configured)
- [ ] Create Supabase project under founder-controlled account.
- [ ] Configure Auth redirect URLs for the production domain.
- [ ] Add only public project URL and publishable/anon key to browser config.
- [ ] Run SQL in a development project and verify profile trigger and RLS.
- [ ] Add server-side validation for roster size, credits, captain and vice-captain.
- [ ] Implement server-side scoring and immutable score/audit records.
- [ ] Implement admin roles outside public profile-editable fields.
- [ ] Configure backups, rate limits, monitoring and incident response.
- [ ] Test account deletion and data export workflows.

## C. Data and product
- [ ] Contract with an authorized data provider for each sport and territory.
- [ ] Confirm commercial rights, caching limits, attribution and outage terms.
- [ ] Obtain licensed player imagery or use original illustrations.
- [ ] Publish scoring rules, tie-break rules, lock times and correction policy.
- [ ] Clearly separate official/live data from sample data.
- [ ] Test with synthetic fixtures and edge cases before public use.

## D. Compliance and trust
- [ ] Obtain Indian legal advice on the current online gaming, advertising, privacy and consumer rules.
- [ ] Keep the initial release free-to-play practice mode: no deposits, paid entry, cash prizes, withdrawals, wallet or stake-based predictions.
- [ ] Publish privacy notice, terms, age/eligibility rules, contact and grievance process.
- [ ] Complete security review and vulnerability testing.
- [ ] Set retention limits and access controls for personal data.

## E. Android and release
- [ ] Choose packaging path (trusted TWA wrapper or native app) after architecture review.
- [ ] Test on supported Android versions and real devices.
- [ ] Configure app signing and secure release key storage.
- [ ] Prepare store listing, screenshots, privacy disclosures and support details.
- [ ] Produce signed APK/AAB and test installation/update/uninstall.
- [ ] Publish only after all launch gates above are approved.

**Current release status:** public static demo only. No production backend and no signed Android APK/AAB have been released.
