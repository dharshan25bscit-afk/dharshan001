import 'package:flutter/material.dart';
import '../models/cyber_models.dart';

class ShieldaData {
  static const List<String> dailyTips = [
    'Never share your OTP, PIN, or CVV with anyone — real banks and officials never ask for them over calls or messages.',
    'Before reacting to an urgent threat or prize message, pause and verify directly using an official phone number or website.',
    'If you suspect a cybercrime, take clear screenshots with timestamps before blocking or deleting anything.',
    'Use strong, unique passwords and enable two-factor authentication (2FA) on email, banking, and social accounts.',
    'Report suspected online financial fraud immediately so authorities and banks have the best chance to freeze funds.',
  ];

  static const List<CyberTopic> topics = [
    CyberTopic(
      id: 'phishing',
      title: 'Phishing & Fake Messages',
      category: 'Scams',
      shortSummary: 'Spot deceptive SMS, emails, and links trying to steal your credentials.',
      explanation:
          'Phishing is when scammers pretend to be trusted organizations — such as a bank, delivery service, utility provider, or government office — to trick you into clicking a harmful link or revealing passwords, OTPs, or card details. They often use urgency, fear, or tempting rewards to rush your decision.',
      readTime: '4 min read',
      icon: Icons.phishing_rounded,
      keyPoints: [
        'Simple Definition: Phishing is a deceptive message, email, or call that pretends to be a trusted source to steal passwords, OTPs, or money.',
        'Check the sender address or phone number closely for subtle misspellings or personal mobile numbers.',
        'Urgent threats like "account blocked in 2 hours" are classic pressure tactics meant to stop you from thinking carefully.',
        'Inspect links before tapping — avoid shortened URLs (bit.ly, etc.) or unfamiliar lookalike domains.',
        'Legitimate banks, couriers, and government offices do not ask for passwords, PINs, or OTPs via SMS or chat.',
      ],
      lawfulNextSteps: [
        'Pause — do not click the link, reply, or share any personal or banking details.',
        'Capture full screenshots showing the sender number/email, message text, date, and URL.',
        'Verify the claim independently by opening the official app or calling the official customer care number.',
        'Report phishing messages to your email provider, telecom carrier, or the national cybercrime portal.',
        'If you already entered a password or card detail, change your password, turn on 2FA, and contact your bank immediately.',
      ],
      avoidList: [
        'Do not open unexpected attachments (.apk, .zip, or unknown PDFs).',
        'Do not forward scam messages to friends or family groups.',
        'Do not pay any "verification", "redelivery", or "unlocking" fee.',
      ],
      legalNote:
          'Impersonation to cheat or steal data via electronic messages is a punishable cyber offence in most jurisdictions. Preserving unmodified screenshots helps law enforcement trace the sender.',
      examples: [
        TopicExample(
          title: 'Urgent Bank KYC Text',
          scenario:
              '"Dear Customer, your bank account will be blocked tonight. Update KYC now at http://kyc-update-alert.example to avoid suspension."',
          warningSigns: 'Generic greeting, personal mobile number sender, non-bank web address, tight deadline.',
          lawfulStep: 'Ignore the link, log in only via your official bank app, and report the sender as spam/phishing.',
        ),
        TopicExample(
          title: 'Fake Parcel Delivery Fee',
          scenario:
              '"Your package could not be delivered due to an incomplete address. Pay a small redelivery fee here within 12 hours."',
          warningSigns: 'No matching order, unfamiliar tracking link, request for card CVV and OTP.',
          lawfulStep: 'Check your actual shopping app directly; if you entered card details, block the card immediately and notify your bank.',
        ),
        TopicExample(
          title: 'Fake Prize or Lottery Message',
          scenario:
              '"Congratulations! You won a cash prize. Share your bank details and pay a small processing fee to claim it today."',
          warningSigns: 'Too-good-to-be-true reward, spelling mistakes, request for upfront fee or personal ID.',
          lawfulStep: 'Do not respond or send money. Take a screenshot if needed, block the sender, and report as spam.',
        ),
        TopicExample(
          title: 'Suspicious Job Offer Email',
          scenario:
              '"Work from home and earn high daily pay! Download the attached .apk app and send a registration deposit to start."',
          warningSigns: 'Free email domain claiming to be a big company, unverified .apk file, upfront deposit request.',
          lawfulStep: 'Verify the company on its official website, never install unknown .apk files, and report fraudulent recruiters.',
        ),
      ],
    ),
    CyberTopic(
      id: 'financial_fraud',
      title: 'Online Financial Fraud',
      category: 'Payments',
      shortSummary: 'Respond quickly and lawfully to unauthorized UPI, card, or bank transfers.',
      explanation:
          'Online financial fraud includes unauthorized bank transfers, fake UPI collect requests, card skimming, investment scams, and loan-app extortion. Fast, calm action matters most because banks and cybercrime cells can often freeze suspicious funds when notified promptly.',
      readTime: '4 min read',
      icon: Icons.account_balance_wallet_rounded,
      keyPoints: [
        'Remember: you NEVER need to enter your UPI PIN to receive money.',
        'Be cautious of screen-sharing apps requested during "refund" or "support" calls.',
        'Keep daily transaction limits reasonable and turn on instant SMS/email alerts.',
        'Always verify QR codes and payee names before confirming payments.',
      ],
      lawfulNextSteps: [
        'Contact your bank or payment app immediately to freeze the account or block the card.',
        'Call the national cybercrime financial fraud helpline (e.g., 1930 in India) right away.',
        'File a formal written complaint on the official cybercrime portal with transaction IDs.',
        'Save bank statements, UTR/reference numbers, call logs, and chat screenshots.',
      ],
      avoidList: [
        'Do not pay additional money to "recover" a lost amount — recovery scams target victims twice.',
        'Do not install remote-access apps like AnyDesk or TeamViewer for strangers.',
        'Do not delete messages or call records before filing a complaint.',
      ],
      legalNote:
          'Unauthorized debit reports made promptly strengthen consumer protection claims under banking guidelines. Keep every complaint acknowledgement number safely.',
      examples: [
        TopicExample(
          title: 'Marketplace QR Code Trick',
          scenario:
              'A buyer offers to pay instantly for your used item and sends a QR code saying "scan and enter PIN to receive payment".',
          warningSigns: 'Entering a PIN or accepting a collect request always sends money OUT of your account.',
          lawfulStep: 'Decline the request, stop communication, and report the account on the marketplace platform.',
        ),
        TopicExample(
          title: 'Fake Customer Support Call',
          scenario:
              'After searching a helpline online, a caller asks you to install a support app to process a refund.',
          warningSigns: 'Unverified phone number found in ads or comments, request for screen sharing.',
          lawfulStep: 'Disconnect immediately, uninstall any unknown app, change banking PINs, and call the bank number printed on your card.',
        ),
      ],
    ),
    CyberTopic(
      id: 'identity_theft',
      title: 'Identity Theft & Impersonation',
      category: 'Privacy',
      shortSummary: 'Protect your name, photos, and ID documents from misuse online.',
      explanation:
          'Identity theft occurs when someone uses your personal information — such as government ID numbers, photos, phone number, or social media profile — to impersonate you, open fake accounts, borrow money, or deceive your contacts.',
      readTime: '4 min read',
      icon: Icons.badge_rounded,
      keyPoints: [
        'Identity Theft Explained: Happens when someone steals or misuses your name, photos, phone number, bank details, or government ID to pretend to be you.',
        'Personal Information Protection: Avoid posting ID cards or boarding passes online, watermark ID copies with purpose and date, and lock down social media privacy settings.',
        'Warning Signs: Unknown OTPs or password resets, unfamiliar loan/credit inquiries, bills for services you never used, or friends receiving money requests from a lookalike account.',
        'Regular Monitoring: Periodically review your bank statements, linked email/phone numbers, and credit report for unexpected activity.',
      ],
      lawfulNextSteps: [
        'Document Evidence: Save screenshots of the fake profile URL, username, messages, suspicious alerts, and any transaction receipts.',
        'Notify Contacts & Bank: Warn friends/family not to send money, and contact your bank or card issuer if financial info may be exposed.',
        'Report to the Platform: Use the social media platform’s official impersonation reporting form to get the fake account removed.',
        'File a Formal Complaint: Report identity misuse, fake loans, or fraud on the official national cybercrime portal (cybercrime.gov.in / helpline 1930 in India) or local police station.',
        'Secure Your Accounts: Change passwords, turn on 2FA, and keep your complaint acknowledgement number for follow-ups.',
      ],
      avoidList: [
        'Do not confront or threaten the impersonator publicly — it can escalate or erase evidence.',
        'Do not upload unredacted government IDs to untrusted websites or unknown WhatsApp numbers.',
        'Do not ignore alerts about unknown loan inquiries, SIM swaps, or password resets.',
      ],
      legalNote:
          'Dishonestly using another person’s electronic identity, password, or unique identification feature is generally prohibited under cyber law. Official URLs, IDs, and timestamps are vital evidence.',
      examples: [
        TopicExample(
          title: 'Cloned Social Media Account',
          scenario:
              'A stranger copies your name and profile photo and messages your contacts asking for emergency cash.',
          warningSigns: 'Slightly altered username, few posts, urgent money request from a "new account".',
          lawfulStep: 'Save screenshots and the profile URL, ask friends to report the account, and submit an official impersonation report.',
        ),
        TopicExample(
          title: 'Unauthorized Loan or Credit Alert',
          scenario:
              'You receive an SMS or email about a loan application or credit card inquiry that you never submitted.',
          warningSigns: 'Unfamiliar bank/lender name, OTPs you did not request, sudden credit score notification.',
          lawfulStep: 'Contact the lender directly to dispute the inquiry, check your credit report, save all alerts, and file a cybercrime complaint.',
        ),
      ],
    ),
    CyberTopic(
      id: 'cyberbullying',
      title: 'Harassment & Cyberbullying',
      category: 'Safety',
      shortSummary: 'Know safe, calm, and lawful responses to online abuse or threats.',
      explanation:
          'Online harassment includes repeated abusive messages, threats, doxxing (sharing private information without consent), stalking, or non-consensual sharing of private images. You are not required to tolerate abuse or handle it alone.',
      readTime: '4 min read',
      icon: Icons.shield_outlined,
      keyPoints: [
        'What is Cyberbullying: Repeated online abuse, insults, threats, spreading rumors, doxxing (sharing private info without consent), or sharing private images to humiliate someone.',
        'Its Effects: Can cause stress, anxiety, loss of sleep, reduced confidence, academic or work disruption, and social isolation—you never have to tolerate it.',
        'Online Reporting Options: Save full screenshots (usernames, URLs, timestamps), then use the app’s built-in report/block tools and submit a complaint on the national cybercrime portal (cybercrime.gov.in / helpline 1930 in India) for threats or blackmail.',
        'Ways to Seek Support: Talk to a trusted friend, parent, teacher, campus grievance cell, workplace HR, or a qualified counselor so you do not handle it alone.',
      ],
      lawfulNextSteps: [
        'Preserve Evidence: Capture unedited screenshots including usernames, profile links, messages, and dates.',
        'Report & Block Online: Use built-in platform reporting tools for harassment, threats, or non-consensual images, then mute or block the account.',
        'Reach Out for Support: Share what is happening with a trusted adult, family member, counselor, HR, or campus anti-ragging/safety cell.',
        'Contact Authorities: File a formal complaint with local police or the official cybercrime portal for threats, stalking, blackmail, or doxxing.',
      ],
      avoidList: [
        'Do not pay extortionists or blackmailers — payment rarely stops demands.',
        'Do not engage in prolonged arguments with abusive accounts.',
        'Do not permanently delete chats before backing up screenshots safely.',
      ],
      legalNote:
          'Cyberstalking, criminal intimidation, and sharing intimate images without consent are serious offences. Always save original URLs and metadata where possible.',
      examples: [
        TopicExample(
          title: 'Coordinated Hate Messages',
          scenario:
              'Multiple unfamiliar accounts begin sending insulting comments and posting your phone number on a public post.',
          warningSigns: 'Repeated targeting, exposure of private contact info (doxxing), threats.',
          lawfulStep: 'Switch account to private, capture evidence of offending accounts, report for doxxing/harassment, and inform a trusted person or authority.',
        ),
      ],
    ),
    CyberTopic(
      id: 'account_security',
      title: 'Account Hacking & Privacy',
      category: 'Security',
      shortSummary: 'Recover compromised accounts and lock down weak digital habits.',
      explanation:
          'Accounts get compromised most often through reused passwords, phishing links, weak PINs, or connecting malicious third-party apps. Recognizing early warning signs lets you lock out intruders before serious harm occurs.',
      readTime: '3 min read',
      icon: Icons.lock_outline_rounded,
      keyPoints: [
        'Use a unique passphrase of at least 12 characters for every critical account.',
        'Prefer authenticator-app 2FA over SMS whenever available.',
        'Check "Active Sessions" or "Logged-in Devices" regularly in your security settings.',
        'Keep your phone OS and apps updated to patch known vulnerabilities.',
      ],
      lawfulNextSteps: [
        'Reset your password immediately starting with your primary email account.',
        'Use "Log out of all devices" and revoke unfamiliar third-party app permissions.',
        'Enable two-factor authentication and update recovery email/phone numbers.',
        'Notify contacts if spam was sent from your account, and report unauthorized access if loss occurred.',
      ],
      avoidList: [
        'Do not use the same password across email, social media, and banking.',
        'Do not save passwords in plain unencrypted notes or share them over chat.',
        'Do not ignore "New login from unknown location" emails.',
      ],
      legalNote:
          'Unauthorized access to someone else’s computer system or account is a punishable offence. Save login alert emails with IP addresses and timestamps for your complaint.',
      examples: [
        TopicExample(
          title: 'Unknown Login Alert',
          scenario:
              'You receive an email alerting you that your primary email was signed in from another city you did not visit.',
          warningSigns: 'Unrecognized device/location, sudden password reset emails for linked apps.',
          lawfulStep: 'Open the official app directly (not the email link), change the password, terminate unknown sessions, and turn on 2FA.',
        ),
      ],
    ),
    CyberTopic(
      id: 'password_security',
      title: 'Passwords, Managers & MFA',
      category: 'Security',
      shortSummary: 'Build strong passphrases, protect privacy, use password managers, and enable MFA.',
      explanation:
          'Passwords are the primary lock on your email, banking, and social media accounts. Combining strong unique passphrases, strict password privacy, a trusted password manager, and multi-factor authentication (MFA) makes it dramatically harder for attackers to break in.',
      readTime: '4 min read',
      icon: Icons.password_rounded,
      keyPoints: [
        'Strong Passwords: Use a unique passphrase of at least 12–16 characters mixing words, numbers, and symbols. Avoid names, birthdays, or patterns like "123456".',
        'Password Privacy: Never share passwords over calls, SMS, or chat, and never reuse the same password across email, banking, and shopping sites.',
        'Password Managers: Trusted managers generate and store complex unique passwords in an encrypted vault so you only need to remember one strong master passphrase.',
        'Multi-Factor Authentication (MFA): Adds a second verification step (authenticator app code, hardware key, or OTP) so a leaked password alone cannot unlock your account.',
      ],
      lawfulNextSteps: [
        'Change your primary email and banking passwords immediately if you suspect a leak or reuse.',
        'Enable MFA on email, banking, cloud storage, and social media using an authenticator app when available.',
        'Review saved passwords in a reputable password manager and replace any weak or duplicate entries.',
        'If unauthorized access causes financial loss or identity misuse, save login-alert emails and report to the cybercrime portal.',
      ],
      avoidList: [
        'Do not write passwords in unencrypted notes, public docs, or WhatsApp "self" chats.',
        'Do not save passwords on shared or public computers (internet cafés, lab PCs).',
        'Do not ignore "data breach" or "new device login" alerts.',
      ],
      legalNote:
          'Unauthorized access to someone else’s account or bypassing authentication controls is illegal under cybercrime law. Keep login alert emails with IP addresses and timestamps as evidence.',
      examples: [
        TopicExample(
          title: 'Weak vs. Strong Passphrase',
          scenario:
              'Comparing "arun1998" (guessed in seconds) with a unique passphrase like "River!Cloud-482-Lantern" stored in a password manager.',
          warningSigns: 'Short passwords, personal details, dictionary words, or reusing one password everywhere.',
          lawfulStep: 'Switch critical accounts to unique 12+ character passphrases generated by a trusted password manager.',
        ),
        TopicExample(
          title: 'How MFA Stops a Leaked Password',
          scenario:
              'A website you used suffers a data breach and an attacker tries your leaked email and password on another service.',
          warningSigns: 'Unexpected MFA prompt or "new sign-in attempt" alert on your phone.',
          lawfulStep: 'Deny the prompt immediately, change the affected password, and verify no unknown sessions remain active.',
        ),
      ],
    ),
    CyberTopic(
      id: 'online_scams',
      title: 'Online Scams & Fake Websites',
      category: 'Scams',
      shortSummary: 'Spot fake shopping sites, fraudulent messages, and suspicious payment requests.',
      explanation:
          'Online scammers use fake websites, deceptive messages, and urgent payment requests to steal money or card details. Learning a few simple warning signs helps you pause, verify, and protect yourself before paying or clicking.',
      readTime: '4 min read',
      icon: Icons.report_gmailerrorred_rounded,
      keyPoints: [
        'Common Online Scams: Fake part-time jobs, guaranteed-return investments, lottery prizes, and romance/emergency cash scams.',
        'Fake Websites: Lookalike web addresses with extra letters, hyphens, or misspelled brand names (e.g., "amz0n-deals.example") offering huge unrealistic discounts.',
        'Fraudulent Messages: SMS, WhatsApp, or email alerts pretending to be a bank, courier, or utility company demanding urgent action.',
        'Suspicious Payment Requests: Unexpected UPI collect requests, QR codes sent to "receive money", or demands for advance "processing" or "unlocking" fees.',
      ],
      lawfulNextSteps: [
        'Stop immediately — do not click links, enter card details, or approve unexpected payment requests.',
        'Take clear screenshots of the website URL, sender number, chat messages, and any transaction reference (UTR).',
        'If you already paid or shared card/UPI details, call your bank and the national cybercrime helpline (1930 in India) right away.',
        'File a formal report on the official cybercrime portal and report the fake website or account to the platform.',
      ],
      avoidList: [
        'Do not trust deals that look too good to be true or require urgent payment.',
        'Do not enter your UPI PIN or approve a collect request to receive money.',
        'Do not pay extra fees to "release" a prize, parcel, or job refund.',
      ],
      legalNote:
          'Creating fake websites or sending fraudulent payment requests to cheat users is a punishable offence. Keep original URLs, screenshots, and payment receipts for reporting.',
      examples: [
        TopicExample(
          title: 'Fake Shopping Website',
          scenario:
              'An ad promotes a brand-new phone at 80% off on a lookalike website that only accepts direct bank transfer or UPI.',
          warningSigns: 'Misspelled domain name, no verified contact address, unrealistic price, no secure payment options.',
          lawfulStep: 'Close the site without paying. Shop only on official verified apps or websites and check reviews independently.',
        ),
        TopicExample(
          title: 'Fraudulent Electricity Bill Message',
          scenario:
              'An SMS warns: "Your power will be cut tonight due to unpaid bill. Call this personal number immediately."',
          warningSigns: 'Personal mobile number instead of official helpline, sudden disconnection threat, request to install a remote app.',
          lawfulStep: 'Ignore the number and verify your bill status directly on your official electricity provider app or website.',
        ),
        TopicExample(
          title: 'Suspicious Payment / QR Request',
          scenario:
              'An online buyer sends you a QR code claiming "scan and enter your PIN so I can transfer the payment to you."',
          warningSigns: 'Entering a UPI PIN or accepting a collect request always sends money OUT of your account.',
          lawfulStep: 'Decline the request immediately, block the scammer after taking screenshots, and report the profile.',
        ),
      ],
    ),
    CyberTopic(
      id: 'social_media_privacy',
      title: 'Social Media Privacy & Sharing',
      category: 'Privacy',
      shortSummary: 'Control profile privacy, protect your online identity, and share responsibly.',
      explanation:
          'What you post online can remain visible or copied long after you share it. Managing privacy settings, securing your accounts, protecting your online identity, and practicing responsible sharing keep both you and the people around you safer.',
      readTime: '4 min read',
      icon: Icons.share_rounded,
      keyPoints: [
        'Social Media Privacy: Switch accounts to private where appropriate, restrict who can view your posts, phone number, email, and friend list, and turn off unnecessary location sharing.',
        'Account Security: Use a strong unique password, enable two-factor authentication (2FA), check "Active Sessions" regularly, and remove unfamiliar third-party apps.',
        'Online Identity: Protect your name, photos, and ID documents from misuse. Avoid posting personal details like home address, school/work routine, or government ID numbers.',
        'Responsible Sharing: Pause before posting — ask for consent before sharing photos of others, verify news before forwarding, and avoid spreading rumors or private chats.',
      ],
      lawfulNextSteps: [
        'Review and tighten privacy settings across all active social media accounts.',
        'If someone shares your private photo or information without consent, capture screenshots with URLs and timestamps.',
        'Use the platform’s official privacy or impersonation reporting form to request removal.',
        'If harassment, blackmail, or identity misuse occurs, report it calmly to local authorities or the cybercrime portal.',
      ],
      avoidList: [
        'Do not post boarding passes, ID cards, house keys, or real-time vacation locations publicly.',
        'Do not accept friend requests or click links from suspicious unknown profiles.',
        'Do not forward unverified rumors, manipulated images, or private messages.',
      ],
      legalNote:
          'Sharing private information or images without consent, impersonating others, or spreading harmful false content can carry legal consequences. Respecting privacy and consent protects everyone online.',
      examples: [
        TopicExample(
          title: 'Oversharing Travel or Location Info',
          scenario:
              'Posting a photo of your boarding pass or tagging your real-time location while away from home on a public profile.',
          warningSigns: 'Visible barcode/booking reference, public audience setting, personal schedule exposed.',
          lawfulStep: 'Share travel photos after returning home, blur sensitive details, and limit posts to trusted friends.',
        ),
        TopicExample(
          title: 'Posting Someone Else’s Photo Without Consent',
          scenario:
              'A classmate takes a candid photo or private chat screenshot and shares it in a public group to mock another person.',
          warningSigns: 'Missing consent, identifiable face or private message, potential humiliation or harassment.',
          lawfulStep: 'Ask for it to be removed peacefully, save evidence if it is abusive, and report privacy violations on the platform.',
        ),
      ],
    ),
    CyberTopic(
      id: 'malware_protection',
      title: 'Malware, Viruses & Ransomware',
      category: 'Security',
      shortSummary: 'Understand malware, viruses, spyware, and ransomware with simple prevention steps.',
      explanation:
          'Malware (malicious software) is an umbrella term for harmful apps or files designed to damage devices, steal data, or demand money. Knowing the basic types—viruses, spyware, and ransomware—helps you avoid risky downloads and respond safely if infected.',
      readTime: '4 min read',
      icon: Icons.bug_report_rounded,
      keyPoints: [
        'Malware: Any software built to harm, spy on, or take control of a phone, tablet, or computer without your permission.',
        'Viruses: Harmful programs that attach to files or apps and spread when you open or share them, slowing down or corrupting your device.',
        'Spyware: Secret software that quietly monitors your activity—such as keystrokes, passwords, messages, or location—without your knowledge.',
        'Ransomware: Software that locks your files or device and demands money (a ransom) to unlock them.',
        'Prevention: Install apps only from official stores, keep your OS updated, avoid unknown .apk/.zip attachments, and back up important files regularly.',
      ],
      lawfulNextSteps: [
        'Disconnect the affected device from Wi-Fi and mobile data immediately to stop spreading or data theft.',
        'Do not pay a ransom—payment does not guarantee your files will be returned.',
        'Run a scan with trusted security software or seek help from a qualified technician.',
        'Using a separate clean device, change critical passwords (email, banking) and enable 2FA.',
        'If data theft, extortion, or financial loss occurred, capture screenshots/notes and report to the official cybercrime portal.',
      ],
      avoidList: [
        'Do not install cracked apps, pirated software, or .apk files sent via chat links.',
        'Do not click pop-ups claiming "Your phone has a virus — download this cleaner now."',
        'Do not ignore sudden battery drain, overheating, or unfamiliar apps appearing on your device.',
      ],
      legalNote:
          'Spreading malware, installing spyware on someone else’s device without consent, or extorting victims via ransomware are serious criminal offences. Keep screenshots of ransom notes and suspicious links as evidence.',
      examples: [
        TopicExample(
          title: 'Fake Wedding Card or App (.apk) Scam',
          scenario:
              'An unknown number sends a message asking you to download "Invite.apk" or a "Reward App" outside the official app store.',
          warningSigns: 'File ends in .apk or .zip, unknown sender, app asks for SMS/accessibility permissions.',
          lawfulStep: 'Delete the message without opening the file. If installed, turn off internet, uninstall the app, and change passwords from a clean device.',
        ),
        TopicExample(
          title: 'Ransomware Lock Screen',
          scenario:
              'Your computer displays a warning saying all your documents are encrypted and demands payment within 24 hours.',
          warningSigns: 'Sudden locked files with strange extensions, countdown timer, payment demand in crypto or gift cards.',
          lawfulStep: 'Disconnect from the network, take a photo of the message for evidence, do not pay, and consult IT support and cybercrime authorities.',
        ),
      ],
    ),
    CyberTopic(
      id: 'data_protection_browsing',
      title: 'Data Protection & Safe Browsing',
      category: 'Privacy',
      shortSummary: 'Protect personal data, manage privacy settings, website permissions, and browse safely.',
      explanation:
          'Every website and app you visit can collect information about your device, location, or browsing habits. Understanding personal data protection, privacy settings, website permissions, and safe browsing keeps you in control of your digital footprint.',
      readTime: '4 min read',
      icon: Icons.public_rounded,
      keyPoints: [
        'Personal Data Protection: Share only the minimum personal information required (data minimization). Avoid entering ID numbers, addresses, or card details on unverified forms.',
        'Privacy Settings: Regularly review app, browser, and account privacy controls—disable ad personalization, restrict profile visibility, and turn off unused cloud syncing.',
        'Website Permissions: Only allow camera, microphone, location, notifications, or storage access when a site genuinely needs it. Revoke old permissions in browser settings.',
        'Safe Internet Browsing: Look for HTTPS (padlock icon) before entering sensitive info, avoid public Wi-Fi for banking, keep your browser updated, and download only from trusted official sites.',
      ],
      lawfulNextSteps: [
        'Audit your browser and phone app permissions and turn off unnecessary camera, mic, or location access.',
        'Clear cookies/saved passwords on shared devices and sign out of all accounts after finishing.',
        'If a website misuses or leaks your personal data, save screenshots, request deletion through its official privacy contact, and report serious misuse to consumer/cybercrime authorities.',
      ],
      avoidList: [
        'Do not tap "Allow" on random website notification or permission pop-ups.',
        'Do not enter banking or login details on sites without HTTPS or with misspelled URLs.',
        'Do not use open, unsecured public Wi-Fi for online payments or sensitive logins.',
      ],
      legalNote:
          'Personal data should only be collected and used with valid notice and consent under data-protection principles. Keep copies of privacy policies and emails when raising a formal data complaint.',
      examples: [
        TopicExample(
          title: 'Spammy Website Notification Pop-Up',
          scenario:
              'A free article site immediately pops up "Click Allow to verify you are human" requesting browser notification permission.',
          warningSigns: 'Urgent fake verification prompt asking to allow notifications or downloads.',
          lawfulStep: 'Click Block/Deny and leave the site. If you clicked Allow by mistake, remove the site under Browser Settings → Notifications.',
        ),
        TopicExample(
          title: 'Shopping on Public Wi-Fi',
          scenario:
              'Entering your debit card details on a shopping site while connected to an open café Wi-Fi network without checking for HTTPS.',
          warningSigns: 'Unencrypted public network, missing padlock/HTTPS warning, shared router.',
          lawfulStep: 'Switch to your private mobile data network for payments and always verify you are on the official HTTPS site.',
        ),
      ],
    ),
    CyberTopic(
      id: 'suspicious_links_sources',
      title: 'Spotting Fake Sites & Links',
      category: 'Scams',
      shortSummary: 'Learn to identify suspicious websites, misleading links, and untrusted online sources.',
      explanation:
          'Many online scams and malware infections begin with a single deceptive click. Knowing how to inspect web addresses, recognize misleading links, and evaluate whether an online source is trustworthy protects you from fraud and misinformation.',
      readTime: '4 min read',
      icon: Icons.link_off_rounded,
      keyPoints: [
        'Suspicious Websites: Watch for lookalike spellings (e.g., "paypa1" or "gov-verify.example"), missing contact/about pages, poor grammar, and unrealistic discounts.',
        'Misleading Links: On desktop, hover over a link before clicking to see the real destination. Be cautious of shortened links (bit.ly, etc.) and urgent buttons inside emails or SMS.',
        'Untrusted Online Sources: Check the author, publication date, and whether independent reputable outlets confirm the claim. Avoid acting on anonymous forwards or pop-up ads.',
        'HTTPS Is Not Everything: A padlock icon only means the connection is encrypted—scam sites can also use HTTPS, so always verify the actual domain name.',
      ],
      lawfulNextSteps: [
        'Close suspicious websites immediately without entering passwords, OTPs, or payment details.',
        'Type the official web address directly into your browser or open the official verified mobile app.',
        'Capture screenshots of the URL and page if you suspect a phishing or impersonation site.',
        'Report malicious URLs to your browser’s Safe Browsing tool, your bank (if impersonated), or the national cybercrime portal.',
      ],
      avoidList: [
        'Do not rely on links sent by strangers in SMS, WhatsApp, or social media comments.',
        'Do not trust a site solely because it appears as a top "Sponsored" search result.',
        'Do not download files or enter card details on sites with pop-up countdown timers.',
      ],
      legalNote:
          'Operating spoofed websites or distributing deceptive links to steal credentials or money is unlawful under cybercrime statutes. Preserving the exact URL helps authorities take down scam domains.',
      examples: [
        TopicExample(
          title: 'Misleading Hyperlink Text',
          scenario:
              'An email displays a button reading "https://yourbank.com/verify", but hovering reveals the real destination is "http://verify-login-help.example".',
          warningSigns: 'Displayed link text does not match the actual destination URL, urgent login demand.',
          lawfulStep: 'Do not click the button. Open your bank’s official app directly and report the email as phishing.',
        ),
        TopicExample(
          title: 'Untrusted Search Ad for Customer Care',
          scenario:
              'Searching for a helpline brings up a paid ad with a personal mobile number claiming to be official support.',
          warningSigns: 'Sponsored ad from an unfamiliar domain, mobile number instead of toll-free helpline.',
          lawfulStep: 'Scroll past unverified ads and check the official company website or the number printed on your card/bill.',
        ),
      ],
    ),
    CyberTopic(
      id: 'evidence_preservation',
      title: 'Digital Evidence & Reporting',
      category: 'Legal Basics',
      shortSummary: 'Learn what information to preserve before filing an official complaint.',
      explanation:
          'Good awareness does not stop at prevention. Knowing how to collect clear, honest, and unmodified records helps banks, platforms, and law enforcement investigate incidents faster and more accurately.',
      readTime: '3 min read',
      icon: Icons.fact_check_rounded,
      keyPoints: [
        'Write a short timeline of events while details are still fresh in your memory.',
        'Capture full-screen screenshots showing date, time, sender handle, and URL.',
        'Keep original files, PDFs, emails, and transaction receipts without cropping or editing.',
        'Store backup copies of evidence in a safe folder or cloud drive.',
      ],
      lawfulNextSteps: [
        'Organize evidence in order: incident summary, screenshots, payment proofs, and ID copy.',
        'Submit through official government cybercrime portals or visit the nearest police station.',
        'Note down the complaint acknowledgement number and assigned officer contact if given.',
        'Follow up calmly through official channels and consult a qualified lawyer for legal advice.',
      ],
      avoidList: [
        'Do not edit, filter, or annotate the only copy of an evidence screenshot.',
        'Do not attempt to "hack back" or track suspects illegally — it can put you in legal trouble.',
        'Do not rely on unofficial third-party agents promising guaranteed recovery for a fee.',
      ],
      legalNote:
          'Educational information in SHIELDA is for general legal awareness only and does not constitute formal legal advice. Always verify current procedures with official authorities or a qualified lawyer.',
      examples: [
        TopicExample(
          title: 'Building a Clean Incident File',
          scenario:
              'After falling victim to a fake job deposit scam, you need to submit proof to the cybercrime portal.',
          warningSigns: 'Cropped screenshots without phone numbers or missing transaction IDs slow down review.',
          lawfulStep: 'Collect full chat screenshots, job offer PDF, bank UTR receipts, and phone numbers into one chronological summary before filing.',
        ),
      ],
    ),
  ];

  static const List<QuizQuestion> quizQuestions = [
    QuizQuestion(
      id: 'q1',
      topicId: 'phishing',
      question: 'You get an SMS saying "Your bank account will be blocked in 1 hour. Click here to update KYC." What is the safest action?',
      options: [
        'Click the link quickly so your account stays open.',
        'Ignore the link and verify directly through your official bank app or helpline.',
        'Reply asking the sender to confirm their employee ID.',
        'Forward the link to friends to see if it works for them.',
      ],
      correctIndex: 1,
      explanation: 'Urgent threats and unverified links are classic phishing signs. Always verify directly using official channels.',
    ),
    QuizQuestion(
      id: 'q2',
      topicId: 'financial_fraud',
      question: 'When someone sends you a QR code to "receive money" on a payment app, what happens if you enter your UPI PIN?',
      options: [
        'Money is deposited safely into your account.',
        'It verifies your bank identity without moving money.',
        'Money is deducted FROM your account.',
        'The QR code expires automatically.',
      ],
      correctIndex: 2,
      explanation: 'You never need to enter a PIN or approve a collect request to receive money — entering your PIN authorizes sending money out.',
    ),
    QuizQuestion(
      id: 'q3',
      topicId: 'financial_fraud',
      question: 'What should you do FIRST after noticing an unauthorized online bank transfer?',
      options: [
        'Wait a few days to see if the money returns.',
        'Contact your bank and cybercrime helpline immediately to freeze funds and report it.',
        'Pay a stranger online who claims they can hack the money back.',
        'Delete the transaction SMS to stop worrying.',
      ],
      correctIndex: 1,
      explanation: 'Speed matters. Promptly notifying your bank and the official cybercrime helpline maximizes the chance of freezing the transferred funds.',
    ),
    QuizQuestion(
      id: 'q4',
      topicId: 'identity_theft',
      question: 'A stranger creates a fake social media profile using your photo and asks your friends for money. What should you do?',
      options: [
        'Argue with the fake account publicly in the comments.',
        'Ignore it completely and hope it goes away.',
        'Save screenshots and the profile URL, warn contacts, and file an impersonation report.',
        'Create another fake account to impersonate them back.',
      ],
      correctIndex: 2,
      explanation: 'Preserving evidence (URLs + screenshots), alerting contacts, and using official reporting tools is the safe, lawful response.',
    ),
    QuizQuestion(
      id: 'q5',
      topicId: 'cyberbullying',
      question: 'If someone threatens you online or shares your private information without consent, why should you avoid deleting the messages immediately?',
      options: [
        'Deleting messages breaks your internet connection.',
        'Unmodified screenshots and records are important evidence for reporting.',
        'Law enforcement requires you to keep chatting with the abuser.',
        'It helps the sender apologize later.',
      ],
      correctIndex: 1,
      explanation: 'Capture clear, unedited screenshots (with usernames, URLs, and dates) before blocking or muting the account.',
    ),
    QuizQuestion(
      id: 'q6',
      topicId: 'account_security',
      question: 'Which habit BEST protects your primary email account from being taken over?',
      options: [
        'Using the same short password across every website.',
        'Writing your password in your public bio.',
        'Using a unique strong passphrase plus two-factor authentication (2FA).',
        'Disabling login alerts to avoid notifications.',
      ],
      correctIndex: 2,
      explanation: 'A unique passphrase stops credential-stuffing attacks, and 2FA blocks logins even if a password is leaked.',
    ),
    QuizQuestion(
      id: 'q7',
      topicId: 'evidence_preservation',
      question: 'Which of the following is the BEST way to preserve digital evidence before filing a cybercrime complaint?',
      options: [
        'Crop out the sender phone number and dates to make images neat.',
        'Keep full, unedited screenshots, transaction IDs, URLs, and a brief timeline.',
        'Hire an anonymous person online to trace the scammer.',
        'Only remember the incident verbally with no saved records.',
      ],
      correctIndex: 1,
      explanation: 'Complete, unedited evidence with timestamps, sender details, and payment references helps authorities investigate effectively.',
    ),
    QuizQuestion(
      id: 'q8',
      topicId: 'phishing',
      question: 'A caller pretending to be "tech support" asks you to install a screen-sharing app to fix a refund. What should you do?',
      options: [
        'Install the app but hide your gallery.',
        'Share your OTP only after installing the app.',
        'Hang up immediately and call the official support number from the company website or card.',
        'Give them temporary access to your email.',
      ],
      correctIndex: 2,
      explanation: 'Scammers use remote-access apps to view OTPs and control your banking apps. Official support will never demand this.',
    ),
    QuizQuestion(
      id: 'q9',
      topicId: 'identity_theft',
      question: 'What is a smart precaution when submitting a photocopy or scan of your ID document for a lawful purpose?',
      options: [
        'Post it publicly so you have a cloud backup.',
        'Add a watermark noting the purpose and date it is shared.',
        'Send your PIN along with the ID card.',
        'Use the exact same unlabeled copy for every unknown request.',
      ],
      correctIndex: 1,
      explanation: 'Adding a purpose and date watermark reduces the risk of your ID copy being reused fraudulently elsewhere.',
    ),
    QuizQuestion(
      id: 'q10',
      topicId: 'evidence_preservation',
      question: 'Should you ever attempt to "hack back" into a scammer’s account to recover your stolen money or data?',
      options: [
        'Yes, it is always encouraged.',
        'Only if you watch a tutorial video first.',
        'No — unauthorized access is unlawful and can expose you to legal trouble.',
        'Yes, if you use a different device.',
      ],
      correctIndex: 2,
      explanation: 'Taking the law into your own hands through unauthorized access is illegal. Always use official reporting channels.',
    ),
    QuizQuestion(
      id: 'q11',
      topicId: 'password_security',
      question: 'Why is a password manager helpful for cyber safety?',
      options: [
        'It posts your passwords to a public cloud so you never forget them.',
        'It creates and stores unique strong passwords in an encrypted vault.',
        'It lets you use "123456" safely on every site.',
        'It disables two-factor authentication automatically.',
      ],
      correctIndex: 1,
      explanation: 'A trusted password manager keeps unique, complex passwords encrypted so you only need to remember one strong master passphrase.',
    ),
    QuizQuestion(
      id: 'q12',
      topicId: 'online_scams',
      question: 'An ad offers a brand-new phone at 80% off on a misspelled website asking only for direct UPI transfer. What is the safest choice?',
      options: [
        'Pay immediately before the deal expires.',
        'Share your card CVV instead of UPI.',
        'Close the site and shop only on official, verified apps or websites.',
        'Send the link to friends asking them to try paying first.',
      ],
      correctIndex: 2,
      explanation: 'Unrealistic discounts, misspelled domains, and limited payment options are classic signs of fake shopping websites.',
    ),
    QuizQuestion(
      id: 'q13',
      topicId: 'social_media_privacy',
      question: 'Which social media habit best protects your privacy?',
      options: [
        'Posting photos of your boarding pass and ID card publicly.',
        'Sharing your live home location with everyone.',
        'Keeping accounts private and asking consent before posting others’ photos.',
        'Accepting every friend request from unknown profiles.',
      ],
      correctIndex: 2,
      explanation: 'Limiting visibility, avoiding oversharing sensitive documents, and respecting consent protect both your identity and others’ privacy.',
    ),
    QuizQuestion(
      id: 'q14',
      topicId: 'malware_protection',
      question: 'Your computer screen suddenly locks and demands payment to unlock your files (ransomware). What should you do?',
      options: [
        'Pay the ransom immediately.',
        'Disconnect from the internet, do not pay, preserve a photo for evidence, and seek IT/cybercrime help.',
        'Forward the infected files to coworkers.',
        'Ignore it and keep downloading unknown apps.',
      ],
      correctIndex: 1,
      explanation: 'Paying ransom does not guarantee file recovery. Disconnecting limits spread and reporting helps authorities investigate.',
    ),
    QuizQuestion(
      id: 'q15',
      topicId: 'suspicious_links_sources',
      question: 'What does a padlock icon (HTTPS) on a website address bar guarantee?',
      options: [
        'The website is 100% honest and cannot be a scam.',
        'The connection is encrypted, though you must still verify the actual domain name.',
        'Your password can safely be shared with anyone.',
        'The site is owned by the government.',
      ],
      correctIndex: 1,
      explanation: 'Scam sites can also use HTTPS. Always check the real spelling of the domain name before entering sensitive details.',
    ),
  ];

  static const List<ReferenceItem> referenceItems = [
    ReferenceItem(
      id: 'r1',
      term: 'Phishing',
      category: 'Threat',
      definition: 'Fraudulent emails, texts, or websites impersonating trusted entities to steal passwords, OTPs, or financial info.',
      actionTip: 'Never click urgent links; verify independently on the official app or site.',
    ),
    ReferenceItem(
      id: 'r2',
      term: 'Two-Factor Authentication (2FA)',
      category: 'Defense',
      definition: 'An extra security step (authenticator app code, hardware key, or OTP) required alongside your password.',
      actionTip: 'Enable 2FA first on email, banking, and primary social media accounts.',
    ),
    ReferenceItem(
      id: 'r3',
      term: 'UPI / Collect Request Scam',
      category: 'Fraud',
      definition: 'Tricking a user into entering their UPI PIN under the false claim that doing so will credit money into their account.',
      actionTip: 'PINs are strictly for sending money, never for receiving it.',
    ),
    ReferenceItem(
      id: 'r4',
      term: 'Identity Theft',
      category: 'Legal',
      definition: 'Unauthorized use of another person’s name, ID documents, photos, or digital credentials to impersonate or defraud.',
      actionTip: 'Save profile URLs and screenshots; report impersonation to the platform and police.',
    ),
    ReferenceItem(
      id: 'r5',
      term: 'Doxxing',
      category: 'Harassment',
      definition: 'Publishing someone’s private details (home address, phone number, ID) online without consent to intimidate or harm.',
      actionTip: 'Capture unedited screenshots, report to the platform, and seek official help if threatened.',
    ),
    ReferenceItem(
      id: 'r6',
      term: 'Digital Evidence',
      category: 'Legal',
      definition: 'Electronic records such as original screenshots, emails, URLs, call logs, and bank UTR receipts supporting a complaint.',
      actionTip: 'Keep files unedited with visible timestamps and store a backup copy.',
    ),
    ReferenceItem(
      id: 'r7',
      term: 'Remote-Access Scam',
      category: 'Fraud',
      definition: 'Persuading victims to install screen-sharing apps so attackers can steal OTPs and authorize bank transfers.',
      actionTip: 'Never install screen-sharing software at the request of an unknown caller.',
    ),
    ReferenceItem(
      id: 'r8',
      term: 'Acknowledgement Number',
      category: 'Reporting',
      definition: 'The unique tracking number generated when you submit an official cybercrime complaint.',
      actionTip: 'Write it down or screenshot it to track status and share with your bank if needed.',
    ),
  ];

  static const List<ChecklistItem> emergencyChecklist = [
    ChecklistItem(
      id: 'c1',
      title: 'Stop all contact & stop paying',
      subtitle: 'Do not send more money, OTPs, or respond to threats.',
    ),
    ChecklistItem(
      id: 'c2',
      title: 'Freeze compromised cards or accounts',
      subtitle: 'Use your official bank app or helpline immediately.',
    ),
    ChecklistItem(
      id: 'c3',
      title: 'Capture unedited screenshots & receipts',
      subtitle: 'Save phone numbers, URLs, chat logs, UTR numbers, and timestamps.',
    ),
    ChecklistItem(
      id: 'c4',
      title: 'Report to official cybercrime portal / helpline',
      subtitle: 'Call 1930 (India) or your local cybercrime reporting service right away.',
    ),
    ChecklistItem(
      id: 'c5',
      title: 'Change passwords & enable 2FA',
      subtitle: 'Start with your primary email, then banking and social accounts.',
    ),
    ChecklistItem(
      id: 'c6',
      title: 'Save your complaint acknowledgement number',
      subtitle: 'Keep it safely for bank follow-ups and official records.',
    ),
  ];

  static const List<HelplineContact> helplines = [
    HelplineContact(
      title: 'National Cybercrime Helpline (India)',
      value: '1930',
      description: '24x7 toll-free helpline for reporting online financial fraud quickly.',
      icon: Icons.phone_in_talk_rounded,
    ),
    HelplineContact(
      title: 'National Cyber Crime Reporting Portal',
      value: 'https://cybercrime.gov.in',
      description: 'Official portal to file cybercrime complaints and track acknowledgement status.',
      icon: Icons.language_rounded,
    ),
    HelplineContact(
      title: 'Emergency Police Assistance',
      value: '112',
      description: 'Immediate emergency response number for urgent threats or personal safety.',
      icon: Icons.local_police_rounded,
    ),
    HelplineContact(
      title: 'Consumer / Bank Fraud Desk',
      value: 'Card Back Number',
      description: 'Always dial the official toll-free number printed on the back of your debit/credit card.',
      icon: Icons.credit_card_rounded,
    ),
  ];
}
