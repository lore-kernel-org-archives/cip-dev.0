Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.34])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7266.1796388815380688489
 for <cip-dev@lists.cip-project.org>;
 Fri, 04 Dec 2026 04:53:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=OqtNFul5;
 spf=pass (domain: siemens.com, ip: 52.101.65.34, mailfrom: michael.adler@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J+RYJJKThL0X/syBpSXMZdZ6M27WheIiK9D84tz3l0O5SKK7FJq9XSYWBoPAu/gFJoCokT0pMROsrOuHoBj+N5m0FZLyKDSF1tYIQOVEPVxQtHT6z60XIbZxOUjUz9P1Nsx+lD8ebDlEz+SC62TcPat6lyvnHTRpgPzQa0rKjhF22ObVgWZmt4VGVlgMb4NchlL9CP436Ez/L4OdE140j7Xo7t8luEuB6dmxmOaQPf/eX7xrhLuz6C2oK9PkMg9X4ejW+FkBwF7b+bfk1oRNJYIa8KqtS/DhD+bPqeBudcIuQ38NFYVT9NcLrW2k13RVvzy3YRtuGVa2MNOtbT7cZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UaYwtIW3le8ElNs+3sl46H7e2GcralY7Vhnl+/FYlr8=;
 b=tf05O4ea877XGcWcZzYx1tjow7KkR1GYFWCMDjOUJUGOBCIQv1oTz3UJMKv67hVRYGVGY8hQE/e/5X1Dpc/UqP9+Df5+JpSn0sberzCPUxq4ZHbNKtRDuB/nBt1O7zE8fR34vRrx9cBNIGeDZzvjuonkC5yi2rO7l2nCLLv5qCCPwAIpy4jb3XLDQTlipHjwLx2AXKl7lUP14cww9e3ARfKjo/pLmiKTpSpS7S4j88P2te/EuBCpvsZuP2brlXLizoVPpVQN/ZUrbM+3vATBjRSlRBtmNMxHp4mG+I1aCIRPsCuIdmC4EBHOzm5/BgRSXDbgbqb0mXBvL/y96PygVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UaYwtIW3le8ElNs+3sl46H7e2GcralY7Vhnl+/FYlr8=;
 b=OqtNFul5AJDFvVNaX6L6/c9G++kMYr/91KsNeWvQQkhHKpIZEhOFAzi9kH3pJTM4kWDNNVG5ys6n40RD18EMvDcJGjPvjBQXI8w7JSqv5JB16cZ6/Gq9+bVHWmeMfMvQK/xUyLqIsc2hzmdvggm2pFYdXy6B3WviX1B35AtZi/WwsJD+Guk+bvCiz5OuxJIigmYO46rjNTlpFWK3HLYPcOZWhXusVJso6/EI8KO/YzPTKDztXW+JSAUV1KhdnjIF0yzjStVk738BsRpjnXRxtKSUR8hlFBR83R3Se42i5OMsox2AuNN33EhWh2e8LGae1n/qoNldW1QopguXdwXmVg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from BR0PR10MB686265.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:2c8:5c::5)
 by DB9PR10MB5504.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:307::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.7; Fri, 4 Dec 2026
 12:53:32 +0000
Received: from BR0PR10MB686265.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::8065:63ce:737:1ba3]) by BR0PR10MB686265.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::8065:63ce:737:1ba3%5]) with mapi id 15.21.0709.005; Fri, 4 Dec 2026
 12:53:31 +0000
Date: Fri, 4 Dec 2026 13:53:16 +0100
Message-ID: <1796388796288902943.4927.0@siemens.com>
X-Mailer: muchview
From: Michael Adler <michael.adler@siemens.com>
To: konrad.schwarz@siemens.com
Cc: cip-dev@lists.cip-project.org, adithya.balakumar@toshiba-tsip.com, koshiro1.onuki@toshiba.co.jp, felix.moessbauer@siemens.com
Subject: Re: Secured SWUpdate Demo in CIP-Playground
In-Reply-To: <AS8PR10MB46800A119908D68B3FBC7F0D8A4A2@AS8PR10MB4680.EURPRD10.PROD.OUTLOOK.COM>
References: <AS8PR10MB46800A119908D68B3FBC7F0D8A4A2@AS8PR10MB4680.EURPRD10.PROD.OUTLOOK.COM>
X-ClientProxiedBy: FR4P281CA0076.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cd::20) To BR0PR10MB686265.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:2c8:5c::5)
Return-Path: michael.adler@siemens.com
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BR0PR10MB686265:EE_|DB9PR10MB5504:EE_
X-MS-Office365-Filtering-Correlation-Id: 0085957f-632b-490b-7f7f-08df520599cc
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|55112099003|10067099003|56012099006|261022105027099003|261021121427099003|261021135927099003|261009223027099003|261102123227099003|261026140227099003|261028144727099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: RU8rT8FmBMak2yaeqi6EE6hKSsj8EQO+Q9+k1/XocYuA+y8jTz/S0OXr+VEEz0rjpj+OoIy9Qp5FiUQwEcDaaZuUwk31LJvXRBv94BHme/zEiNkHJ+CL8coYn5v4faBzGLfytRlLvmblzMsx6o7PpxIoA58abJtNjBUwQZYI+B77gha5uKY7+wOMl5emtNbcBUhezHgWsdKpx3XfhAH2skCoGHADbLrYoOwIkLI4tVXY3wsyc/nRih11nLoWHBu5mbPxAL1Gumv16ZHaeRLrWiufpvudlUpfI7y0Ug6BI6Fw+YYVHPrPLRA9o7rEHfbMFztpkfKB6lMQE3TEV02CWkXllGruclK5+t9zykl5TXJ4yg+DdSQM8rXB4eVyLR9Ww8IfkdnmYZEW7jlRiSPaCls+Mt9dNdw5Nn50cndzv4B0v++rsoa4CEbRnJanE+p/gnppmdtkSV7QQV+WlHx6x7y1LN4e5hLJgpQFs9i/t9FbEz6PHWwdDupblyz8ogvjxCoQdw2PjdLk/tms2kt2aXGlm+2lz/+jXqiqeDr90iZjAgurNjdKkDoRF1ZSVQDwQbSPYtQdbg4QKAcrlP/v1sxKFs233/yih3kGWwVtVxG/Cbf+k2a+hwJbsATH7YE5qOp+F2NNjaYlccLWxr/qefSbdN0j4To8ZXlL4HOn8Z8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BR0PR10MB686265.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(55112099003)(10067099003)(56012099006)(261022105027099003)(261021121427099003)(261021135927099003)(261009223027099003)(261102123227099003)(261026140227099003)(261028144727099003)(18002099003)(22082099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?SEjMKJkW4rk3TciTV7V8jB6vPmwh2Qwa0wvqlpwbf4czxPvPjrSeZVTg5m+w?=
 =?us-ascii?Q?ZESQGSvkWm2w9ODPLFhdEfLEkCr3GFvHNqo+IVM1oSTXH4kt2d/4+MyomZHp?=
 =?us-ascii?Q?nepb9sWzikZTdTyPdjTPeB5eQHreHPv+DAyeJWjMyPJnKxB212saPxlrhVVs?=
 =?us-ascii?Q?lCCi6BALyTJcuMnAxgqc58muavAR5hY1LP09HGxF5nEW6vOc9W8QSlzKcaiy?=
 =?us-ascii?Q?QbkixHTn7sLyc1q7ohDjVKl+yMzYWG5GdMymVX3+Zv/8XKuJ/PkUhE8dhldU?=
 =?us-ascii?Q?PKnbexsFkfOmwGOVDueKM6EIrP5qXf06BpTKlCqnxNciRE8M+LsZYuaHzT55?=
 =?us-ascii?Q?O0ulx+G3723FV7KoXDRKi141SbhKGUoEx+ceHmlnallM06rzrGoRtnO3MIvB?=
 =?us-ascii?Q?wI/PHHKIa6MyUFxq03IjCO9/T0BeVfTO0eNJN/u1HWbSp+BOz987HNGTg/NF?=
 =?us-ascii?Q?qRvrIffggrZJaKSYV3BodYRSA0rY9QShdksRI3XBK5QmPB1mbJf23EkNYfSJ?=
 =?us-ascii?Q?088ZI8EVtwT5fFz68NCgLIzlddxLfaiXc3sTsGKsJ9Q45R2H4q/fWf0+dIy5?=
 =?us-ascii?Q?jUIMjrjIvJ8A8A+jO1SoSG/OgJOQonOEAuxqDsU9n6BqT4QwBRnmnfbT1JFq?=
 =?us-ascii?Q?v0S6pZjF9QoRB/vUnQvLWGSdw8U13SBd8GfWddTjYZSheG7qfaNq3FyCGlUx?=
 =?us-ascii?Q?7a4Jv1W/cr/uT5bqZIR6nhVJ+PJjl/5Re/OQK9SdgSdBtwlZFjnL484/ToPm?=
 =?us-ascii?Q?UlZLq+In8xOXMzxPcMy8S6xakXjvGB0CY09YmNnuC6zdHB/qMEBwFEJhpkV2?=
 =?us-ascii?Q?H5Tu0y91pqFNT+YxOSaOW+ZBf3KivXS/hM+BLmEHvcfqjJsd7SBwLFLrbTzU?=
 =?us-ascii?Q?3uJ12Wr81T0M9s3yf7cY6KIfTjTKBHwP12lf/mdiC/WQhkcwH/ODzib/2bru?=
 =?us-ascii?Q?ZAGemDFNnYixNgxQclnRCD6QSWZKn5BtCuUGEOsOZXYbX6MagVJ/DhDhSJ8j?=
 =?us-ascii?Q?zdsTjcHEKUC+VkB5O3NVwKBJRYMHYuMHemfdvV6RymNCUidmiQa8Ul5aSdFm?=
 =?us-ascii?Q?ZTjnzNtki1aPBxqK2YTxQsX6lNC8L+rbODWxSmI7QUtxeb71Asxnc+jmHqAb?=
 =?us-ascii?Q?mj8JJ8UVbxZswRrG4EHH3+vcHMb26hvsn9o3BMLGjtSkJkLYagg8uySe1Xjq?=
 =?us-ascii?Q?ej0QVbZvfKFSOL0GVdM5v9niqvl6JMLKM3rrKQeLo4nyCxyvMCpqIhzEZLMt?=
 =?us-ascii?Q?2rVZ3UgGJYwQ9uoERERrJlzIo33rYCiCkAtRf6v8eOtbjY/qeL/MZRibJjbg?=
 =?us-ascii?Q?ZH/tSLEnt3jugaojMlkS4rTkJtKbZUTfuQjFFq/8mlJdHEExTV7Ka9qHHqVd?=
 =?us-ascii?Q?yyGMUa2GVn6wl58ifWKFCtlCSWs3tENtM19uucOCkpG8oS4hDjGgNqOexykN?=
 =?us-ascii?Q?eQbnW8g29RvLzWw0mdxV5jboD/Cm5swmV8dfvbGCwhk4ODqbpEosb0ZY0pqH?=
 =?us-ascii?Q?gw91C1lqzzhjAS4ZkRRvWh4DFGE3QFQwecW5XRYp0jY0u8oogGhw5BHbpbR6?=
 =?us-ascii?Q?5ZkC5ketfP2EtcE82Mc634rAFIf6YCxIoRQahvj+pp5aCH7mrossNjWlQeAK?=
 =?us-ascii?Q?eiuA9iwJDGzhyTh576SSN7HwzNwrDS2BrKMvwnayiDeP0mtB7PIg3ABdzWIv?=
 =?us-ascii?Q?5WVRkCHecsLcBbbO51/C/TZi53NhzmfDrOjBQo9Vh55lLT7VslZNQThHOMt6?=
 =?us-ascii?Q?lpN/oh6ebQ=3D=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0085957f-632b-490b-7f7f-08df520599cc
X-MS-Exchange-CrossTenant-AuthSource: BR0PR10MB686265.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:53:31.9349
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gLM2P2rPhV0eGub3y5Ry2YU2LPibbot8uHKBl/zflZ65nX5e+62RDCexepcO6oKmOEecIbXSdCU9sOggwn2vwlrMyCNiFV/HfdzQInABDwI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB5504
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Fri, 04 Dec 2026 12:53:39 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25307
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

...and while we're at it, we might want to discuss the state of https://gitlab.com/cip-project/cip-sw-updates/cip-sw-updates-demo.
The last commit is from 6 years ago.

> We would like to showcase this in the cip-playground ([1]), parallel to the existing sw-update-demo, e.g., with project name sw-update-secure-deployment-demo.

It probably makes sense to have one project, but maintained? There's a lot of stuff worth sharing with that project.

Kind regards,
Michael

-- 
Michael Adler

Siemens AG
Technology
Connectivity & Edge
Open Source Embedded Systems
FT RPD CPC OES-DE
Friedrich-Ludwig-Bauer-Str. 3
85748 Garching, Germany

Siemens Aktiengesellschaft: Chairman of the Supervisory Board: Jim Hagemann
Snabe; Managing Board: Roland Busch, Chairman, President and Chief Executive
Officer; Cedrik Neike, Matthias Rebellius, Ralf P. Thomas, Judith Wiese;
Registered offices: Berlin and Munich, Germany; Commercial registries:
Berlin-Charlottenburg, HRB 12300, Munich, HRB 6684; WEEE-Reg.-No. DE 23691322
