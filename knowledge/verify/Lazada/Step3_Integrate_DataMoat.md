# eTaxGo Submit Access to Sensitive Data on Step 3 Integrate DataMoat

## Status
Wait for lazada review

## 1.Password Storage Requirement 
Please specify how application users passwords are stored in the database ? The application should encrypt and store the user's password using a secure hashing algorithm with random salt to prevent privileged users from obtaining the user's password , please refer our guidelines section 5.3.2 : https://open.lazada.com/apps/doc/doc?nodeId=26200&docId=118115

Provide details: Our application does not store user passwords in plaintext. Instead, we use a secure hashing algorithm, specifically bcrypt, with a strong work factor (cost of 10 or higher) and a randomly generated salt for each user. When a user registers or changes their password, the plaintext password is mathematically hashed with the salt before being stored in our database. During authentication, the user-provided password is hashed using the same algorithm and salt, and the resulting hashes are compared. This ensures compliance with Lazada's Security Guidelines Section 5.3.2, protecting against unauthorized access even in the event of a database compromise.

## 2.Password Strength Requirement
Please specify the password policy implemented in the application ? Password should have at least 8 characters, containing at least one char and one number and one special char, please refer our guidelines section 5.1 https://open.lazada.com/apps/doc/doc?nodeId=26200&docId=118115

Provide details: Our application enforces a robust password policy to ensure strong user authentication, adhering to Lazada's guidelines (Section 5.1). The policy includes:
- Minimum length of 8 characters.
- Requirement for at least three of the following four character types: uppercase letters, lowercase letters, numbers, and special characters.
- Prevention of consecutive letters, simple numerical sequences, or consecutive keyboard characters.
- Prohibition of passwords strongly associated with the user (e.g., birthday, name).
- New passwords must be different from the last four previously used passwords (history is stored in encrypted form).
- Empty passwords are not allowed, and default passwords are strictly prohibited.
This comprehensive policy ensures a high level of security for user accounts.

## 3.Password History Requirement
Please specify the password history implemented in the application ? In password reset function, system should ensure the user does not reuse any of the past 4 passwords. This requires the system to maintain user password history., please refer our guidelines section 5.1 https://open.lazada.com/apps/doc/doc?nodeId=26200&docId=118115

Provide details: Our application implements a password history check as per Lazada's guidelines (Section 5.1). When a user attempts to change their password, the system verifies that the new password is not among the user's last four previously used passwords. This history is maintained securely in an encrypted form within our database, preventing users from cycling through recent passwords and enhancing account security.

## 4.Data Encryption
Please specify how sensitive data is stored at your end ? Data encryption required for data which fall under the data classification confidential and strictly confidential, e.g. customer name, phone number, email and address. please refer our guidelines section 5.3.2 https://open.lazada.com/apps/doc/doc?nodeId=26200&docId=118115

Provide details: Our application implements comprehensive data encryption strategies across all stages to protect sensitive information, adhering to Lazada's guidelines (Section 5.3).
- Sensitive data, including customer names, phone numbers, emails, and addresses, is encrypted when stored in our databases. We utilize strong encryption algorithms such as AES with a minimum 128-bit key length, operating in GCM mode, to ensure confidentiality and integrity. Encryption keys are securely managed and stored separately in a dedicated key vault, isolated from the encrypted data itself, and are never stored on the client side. Access control mechanisms are strictly enforced to protect sensitive data storage.
- All transmission of sensitive data, both externally (e.g., to/from Lazada APIs) and internally (between our application components and backend servers), is encrypted using Transport Layer Security (TLS/SSL). We enforce the use of strong protocols, specifically TLS 1.2 or higher, along with robust cryptographic cipher suites to prevent interception and tampering.
- Sensitive data processing and calculations are exclusively performed on the server-side to minimize exposure. For presentation purposes, sensitive data is desensitized (masked, anonymized) according to Lazada's recommendations.

## 5.Password Expiration
System should enforce user password to be expired after 90 days. please refer our guidelines section 5.1 https://open.lazada.com/apps/doc/doc?nodeId=26200&docId=118115

Provide details: Our application strictly enforces a password expiration policy to enhance security, in alignment with Lazada's guidelines (Section 5.1). We require all user passwords to expire and be modified at least every 90 days. To ensure a smooth user experience, the system proactively reminds users to change their passwords periodically as they approach the 90-day threshold. If a user's password expires, they are locked out of their account and are forced to reset their password through the designated password reset flow before they can log in again. This process helps mitigate the risk of compromised credentials being used over long periods.

## 6.IP Whitelisting
Whitelist the IP address in Lazada Open API Platform of the server that hosts your application. If the IP whitelist is enabled, API calls can only be initiated from the application hosted on the bound IP server. Take the following steps to enable the IP whitelist feature. 1. Click Manage in the App list to open the App Overview page. 2. In the App Management navigation panel, click IP Whitelist. 3. On the page that is open, enter the IP address of your hosting server in the field. Supported formats include 10.10.10.* and 10.10.10.0/24 4. Click Submit.

Provide details: We have implemented IP Whitelisting for our application by configuring individual server IP addresses in the LazOps platform, strictly following Lazada's security guidelines (Section 4.1.1).

Added ONLY the following individual Server Public IP addresses that are authorized to call the Lazada Open API:
   - 20.195.114.103
   - 20.197.65.145

We explicitly confirm that:
- We have bound ONLY individual host external network IP addresses (not IP network segments such as 10.10.10.* or 10.10.10.0/24)
- Each IP address represents a specific production server authorized to access the API
- No wildcard or CIDR notation network segments have been configured
- This ensures that only explicitly trusted servers can call the Lazada Open API, maintaining the highest level of access control