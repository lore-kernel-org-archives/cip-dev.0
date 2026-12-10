Received: from GVXPR05CU001.outbound.protection.outlook.com (GVXPR05CU001.outbound.protection.outlook.com [52.101.83.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.23263.1796916314140676050
 for <cip-dev@lists.cip-project.org>;
 Thu, 10 Dec 2026 07:25:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=hi43aigT;
 spf=pass (domain: siemens.com, ip: 52.101.83.44, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p6WxWLRo6jYJeQDaQXTJS/uXnf6QnyLvpLTpytU5vmeSAyBfAyWGWpCRm02OjZq0esceppwe7cNzTvSkPxqbU/Vs8dRCKY4TXKRRtsdD8HyQwO/pbCes+HgsBSsMME4oHX+ImHQB57NI1cmrWW3kA88EgCyn9mRfkpVaLpB46nzIGWDAOusUjj7ul9uxXxBvaQHmpW5Xa0Vxy1SPTbHHxFi1Kdszii6qzRnngScOqYFQ7gUI5DD1Js4QsA4xxuDC2xJI9qFe2Rgi15AaLeAuaDlJOkvj0s0X0Hwo345+mnlhyT1Cktl0azaiEDYvZoRlaTAZVFeSIT+Q1g4ZI91yNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vgCmwIOPayB5d2Pw/Cya6xpdLGgj5SRvRzXlOwV/E4M=;
 b=hiqGDD+lLB3eE6aTQgY9esNQxL2XK4I3dA9uIfvJHtVxIiYbezUCRexQMf+MMV8wnTB/7QEkcbK9iVsUmoh0XxBle8bYy/NlbaiC+2ymGokS/I1AKfAaVD5YaEsYvVfC67ueykJ3mKsggv70oxyiwT3LRWNNVTKmTZnggj5NTt5BXC/u7Mc5kuEjulNzIDeIpaAXKERrEMxcUzbNXWIOK4UxvIozzzOnMMT5NPg6ok8tLKOcQwJVjR7zgMumSGSjKkNQ1gsxK8NiOSzduB+2y5NPtTri5jxa9hO9ZTrG3WwiNa/QmjwHG+6g2XAUA8hS1mXw7DdFDuQjMw/U0a9Z7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vgCmwIOPayB5d2Pw/Cya6xpdLGgj5SRvRzXlOwV/E4M=;
 b=hi43aigTUquv0oZ9r5sIrfqwVobPXLUEI9Ty/CSYJNBCTNNcBX92hJUtXzjdU/CSAJSC8hVCU0HNQGrfyxs/quA1iEKvPv+Oj8usRD2MT7MK2ASpmrq9lgbjtKPMfqk1H/C/xHGUnL+elIFCo+yACZtHhK8nPOwTAWe/Z3CLRAaDAmh49/FRcjJIbFdznPEgpS9AsQXtUMJagCj/OYXvdi2Y8fXtdkj3462hGrdPy6kDvH81qH29vpHxxO7PFbnBaIHgFiYAXEqzvgoPSd2GyN+/4J5TOTyUIFgaUaBgqgSrK8CmiP1L6dE0fCGl8LqWF4cjrEMjiFo+aNx2JvApww==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by PAVPR10MB7034.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Thu, 10 Dec 2026 15:25:08 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 15:25:08 +0000
Message-ID: <036cc1e4-8885-4526-aa9d-b497b3675e49@siemens.com>
Date: Thu, 10 Dec 2026 16:25:07 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [cip-dev][isar-cip-core][PATCH v2 03/10] ci: make the lavacli
 image tag configurable
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>,
 cip-dev@lists.cip-project.org
Cc: chris.paterson2@renesas.com, nobuhiro.iwamatsu.x90@mail.toshiba
References: <20261201141553.379881-1-quirin.gylstorff@siemens.com>
 <20261201141553.379881-4-quirin.gylstorff@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261201141553.379881-4-quirin.gylstorff@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0005.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a::15) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|PAVPR10MB7034:EE_
X-MS-PublicTrafficType: Email
client-request-id: e80678cc-d3d1-4bab-bab9-69a3e2c5ad13
request-id: 85311a98-1ef3-4231-9830-08df56d1c658
X-MS-Office365-Filtering-Correlation-Id: 85311a98-1ef3-4231-9830-08df56d1c658
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|55112099003|10067099003|261022075727099003|261022115727099003|261021121427099003|261102123227099003|6133799003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: SAbBZDwpEGgrtQ5HPzP+of3mEAYs4p83oq60y4fOYZj7G4SBzuc5CCT1hejY2RiGm25opJZ/cSzCRNNTqHXt/8SIrxUOvfqOkkQcOalwTPDG+QGOf7Fg40hthJ4Ymv2xZnmf/EMusX5MyQfhUwBG5ZWlwSJkXtuLJ6xKGnDAK0JJ5ukNkB7CLcz7iUvYKkU+/ZvQecy7LJ61/PphhsM72weWu04+JVlyPrmn2pJqmHsd9IIKzS7EWFPYnrv/ZrJlkykmsJFset+JFnIgHu0OTJ4nDDlaDy7g1z/b7gWi68UN9uJuoEdpgoGXGGZJJxIvkuRmlh1APrA0drv8kfXXk5okVYz4JMeD5QqSU4ozeUxgo5WA4sE8v0EffbKiOcBEyHQZbwoZAZy7Ax+GKukaEfF5errVRs8GpJnMpuqB9GU5q4WDINUTx4Q1sAN8/y8efw16LVqxV/XagbiSvTaW5niAWroHneVullEHdaegDEL0GEyjI3qUPrj1Bi+BJLfPjeSzckAInQfb+/nZyy5IHih8/p6CELNQklZD75BvulljwQAmoUrdperiB4cZ4I3VlMM4o/0FR3Sr1mbNMryXmGBTZP2RLnlOnmx9R0mupQyGaonIsydZYMpNYlYDZpUsrq+IVdoSmG872zp3ZB80xvHjlSVasFGbn/WlUuVdWrE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(55112099003)(10067099003)(261022075727099003)(261022115727099003)(261021121427099003)(261102123227099003)(6133799003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aGxvalE3VzJsaUM4VUZ5TXc4U2tjU2hyNTI5SkNEcUZTMk4vQnFWUmd5cjFk?=
 =?utf-8?B?K2RzZTdua0RJS1dkWE1kcE9jODhYS3BqRTdaak9nTjUxWjFwa2JZV2xiUFB1?=
 =?utf-8?B?S1N0b1I5Y2RhYW5rUXpvU2NFZmZsamJndFJtTjJHY3N5a2s1RHAvaWQ0MmdD?=
 =?utf-8?B?ZUx4Q0JlMTRlcVF3NzFsaG1FMzNIM3BrTVdTdnh1ZFp6eTE5Y0wweFRVZGpQ?=
 =?utf-8?B?dVpvVExwSTU0b1JoQXdkUkpleGpXL2FQWWV6Zklxa2dMWThVZUVrL3hSbmFW?=
 =?utf-8?B?K0VyS3BHTnRLSWFuUWNxNk1VZTVVVkwyZnF2YUFiVmptZ29MYnNsb3cvZi9y?=
 =?utf-8?B?dXRBaittT3FuRy9rY2JXS1lNUjVIeUZ1azFKODM3aHZIT1BUc3hFT0ZzWmhx?=
 =?utf-8?B?MjFrMDNiOG1QNm1yWjA0bzV2SDB2RWZKS0srQXA2czdKbWxHSlMzZ1ZEM0t5?=
 =?utf-8?B?SWpvdFNTb2pqNHV1RnpwcTNqU3A3eFdwczAxTk9TK2xQdzVFLzU0S0R6dTVm?=
 =?utf-8?B?M3hZbC9zTkFIMVJ4VllxMWVISndvOSswdGhDc1pLQkExUkJZTFFjcWc3YkRN?=
 =?utf-8?B?dmt3c2hEOFh0c3hRK1JhQ3FBQmRYckRaQWc0NVRDTXFnQ0NzLzhJUG5wZG44?=
 =?utf-8?B?M3lJeDViaHptZHZRTWsrZS9OZmowQitYdEhmZEg5VU4rc3p2bHIwcmRobDlq?=
 =?utf-8?B?Z3VtYmhUV1J3R0NsU28vQVZYblJ3WlBRV0laU0dLVmEwZlBVdUQ1RlhENW8w?=
 =?utf-8?B?UzhLSE9JTmZaL2FiTlJJaGtwQkNzU1JUMG11QVhXM2RXQXZweG9xMStrMFc0?=
 =?utf-8?B?OWJWQ0NEVW16dkt4U2g1S3ZNWlFiNEhYT2FaVHA4bjlDUytSNG8wVlVPNXZK?=
 =?utf-8?B?V1A2LzBUN05MOXVRVjdLVzZEcm1BaWNPWjlia25tRENLV1JaN0VOOGlOTEdB?=
 =?utf-8?B?MnovVllnSlNPSWZjVFhqRlE5MWUzN01LUmlIejRUN0tiV3NiTElqZVVSUmdZ?=
 =?utf-8?B?M29VS1V1c0RpS0l6cnpWMWpTL3RZcmhnU2loak9oYUlKV2dMbFhNSno4THRv?=
 =?utf-8?B?R1FheXpXU25xSjVBWWZBeXg3YlhxREpDSW51TzRmN2ErMkw5Y2lLWXpadEN4?=
 =?utf-8?B?THhxYm9IKzQ4dzhrYXVUNFc1SDgrVUhCVEduL2Foc2JDS2krMG53bzloSHBl?=
 =?utf-8?B?bnFqa1FLVmdqbjJRWDM3anJQbldtNGE2UHFSdFZaRWkrY0oxeEN2eit0WTQx?=
 =?utf-8?B?VlY5cjJaY1h5NDE2OW5lWHB1NUxrNTkzNmVoZ3AwUnVjZllISlNOSWRwcytE?=
 =?utf-8?B?RWV2ZGR4N2poQjl1citNeUh6TWFYbi85czhlREk3dVJudmdKZHFYbXpraE9Q?=
 =?utf-8?B?MXVNeFJkekxJY0d5am9lWHYrVXprbHRJYmhJRnhhMHRxMU5OT0w5NjBpWTZl?=
 =?utf-8?B?QTZacDc5U0x2V1liVWI5MjhGa0ZxcTJaWGdqR3M0b2J5bU5uN0o4OWEzbzJB?=
 =?utf-8?B?SmtwQkFXU0RQT09KZWhTUXRmTm9mcXpSb05HaGhBTldaZDM5WFZIb3ZXMjY1?=
 =?utf-8?B?YXRqbW9uRmpWUVNQMW5lOE4vcmd1b29veTg4d2FaR1V4b3FFWU1qVmExWHVm?=
 =?utf-8?B?QzNMSG9JRDFqMlhXa090OGJ1TVJRS2pjdEVUZTlrQUJ0dXVXUHRRVmFZQ28w?=
 =?utf-8?B?Vlhwa2NnTmVid0dJWnBRd0VDRFc3UkVOU0JnLzY0VXZ4d0lFOFlhQllNM0xQ?=
 =?utf-8?B?Y3gzYlpiVU5nUGxBaDROUEZyeXJ5UHh4Q0J1Q2ZKdldLMWNwT0tySkpnbUZl?=
 =?utf-8?B?UDcraW9HZXp0N3RCRU5QbzZ0QWRrU1BHWWdaNTYvb0RqMm5aYUd5VGZPL2lu?=
 =?utf-8?B?eXljQ3c2VENpakM0Y20wcHI4NjlsUXpIb1R0Z3hqMVFISHNMZENmY2t6bEJt?=
 =?utf-8?B?SVREZXpaN2g5WnNGckkwSWRvZE0yWC9lc2pUdFp0cThERDFUcXczaGZiTTY5?=
 =?utf-8?B?aE9EbjZENGpLMXBac0dGRzFBV0JFQ0hLUkFBL3E3NEtnRTdmWmVOUHEzNy9L?=
 =?utf-8?B?YTBIUUpYdE0xSUZGbms4dDZheS9Za0NYZ3VkbWp4U29SdjhFVGVpZ09RbWJq?=
 =?utf-8?B?N0x1UGQ0Q0p2dEVZTEdKSFpRVi80QTNwUmtxdHF4aXQyNmxwS2ZaVCt6RWUy?=
 =?utf-8?B?QkJUTFlhK2RUeHNHRHROZ0VsdWlwNXNXOWRCbXBrSWU2UG1Qay8yNm9qN21C?=
 =?utf-8?B?T0drcXh5ZloyZ29qS3oxVjBVK2pWY2NudTRERTZ5MXZmVTdBcnlRVFhxUVFh?=
 =?utf-8?B?SG95YUx2bzc3bzJybGpxcjZVYVNZRHJ1TkxMSm9HVGJkTHM4SlFMdz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 85311a98-1ef3-4231-9830-08df56d1c658
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 15:25:08.6384
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gl92pO2ulQDn0BgMnWKbzDn1qYGr89irh5CYn4dlZXCQ31kzMSHJZpbaTBOv1z8ECGQGH/4kKFA91pxomlvwTg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR10MB7034
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 15:25:20 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25326

On 01.12.26 15:15, Quirin Gylstorff wrote:
> Build and use the lavacli image under the tag LAVACLI_TAG (default
> "latest"). A branch that changes the image can then publish and test it
> under its own tag without replacing the image that the other branches
> use.

We just solved a similar scenario in OP-TEE by building the image as
:testing, then triggering a (sub-)pipeline to use it for the first time,
and finally auto-tag it as :latest if that passed.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
