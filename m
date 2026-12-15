Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.19])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.98262.1797334913197013193
 for <cip-dev@lists.cip-project.org>;
 Tue, 15 Dec 2026 03:41:53 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=fsVHbGuw;
 spf=pass (domain: siemens.com, ip: 52.101.84.19, mailfrom: christoph.steiger@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k78+cC3Z37NiPRUex4UHdkJyfFcIrNDU5lt39/PZfKenFZl7gdColyYZeh/IBnKkf43h+KXk0ZeFn6MaL1KspsVT23ZWeXND0Qi8zsxPtrj4VgU4H3PaGoZtkYPE1duqkhjkk/OU+qblJS+9gG8HLxRQLWsHIE8bPWEx2LEo5tOe4Q0BwTtPUm+1f+Uv80XT9RvYIRnqugVx/zMeLEe+5Y/Pc7WqxPNCsfsryajKBsZht5s2C3pvAxPNga+dQLnooXF2ySe/M81mRDIlXvOncbn6oG+PqpJmPZnH41K9ymo40ek7jh7miaj2F0DlPJ25pI7oQ4QD3KJzPdnvoxCiEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vRw1qkQ2aP+bTfzfZ1qqHu4g1RSnCgpjP2+vH93OiIU=;
 b=EW/xLvlQ2tbQwCD/uMSqYl13SvYBlKkHEhI4LepsILpGKXA7naGzcecDeNCakYpNwFlc+9USC5Y9GPwJOAcoe3wMDCQgwoVBmOAnu7zkKSblAsz03cfrmwDOVtLadNLP/rMNITTxT6QRwgHsoARjR5dO45RbGbxwR9gMJ6inr4svoXqtvkgPvrtvsVo3pDKYjKV3fm11CBEFaBxzrkaGbYfRouHyOgwuBGcWMR8Ms2/crywcbFmxW3eoKOwmowr1SIOP0g/KVwChZn7qRTuuFjkpsiy25T+pAzcTPRQaOEGSSJqmZqR/gUiLt2dSsFsb+fK3WfSHwUaSc8JmK8unTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vRw1qkQ2aP+bTfzfZ1qqHu4g1RSnCgpjP2+vH93OiIU=;
 b=fsVHbGuw+PCcRSCJlx6ZUL1HuzQLUHRTf11fq31vJHvMZ6QXEuEOulfqbD22CP96l5Fe3VBbxQYoj8KkZlFVe+ZxCGzxl8XkIZRokbvk320+7Hyqul8OudJKXB8qdYTr0zXNTNT1Tl25ClGPgaomRMGckfLW6H1buamMXPRhD+upWFfMNoWvY/ascqLkfEEPtKNRM8C8MkDVgz7hdpDC1Juv7DBZWehjMl6nl1nyP1fl4W/zQ6yiuMQWFxGEIS+rQjLf/4dubPJB5VX9qcAPYx3POOX90QORoDjww47bvv7yDALDEevlq2rvA0giygD7DeCSkxkmU9Te1xIPSs2b8w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM4PR10MB9423.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:6cf::9)
 by GVXPR10MB6007.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 15 Dec
 2026 11:41:49 +0000
Received: from AM4PR10MB9423.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a827:e723:4265:20d7]) by AM4PR10MB9423.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a827:e723:4265:20d7%6]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 11:41:49 +0000
From: Christoph Steiger <christoph.steiger@siemens.com>
To: cip-dev@lists.cip-project.org
CC: jan.kiszka@siemens.com,
	asmadeus@codewreck.org,
	felix.moessbauer@siemens.com,
	quirin.gylstorff@siemens.com,
	Christoph Steiger <christoph.steiger@siemens.com>
Subject: [RFC PATCH 4/4] scripts: add SBOM cve check script
Date: Tue, 15 Dec 2026 12:41:30 +0100
Message-ID: <20261215114130.455776-5-christoph.steiger@siemens.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215114130.455776-1-christoph.steiger@siemens.com>
References: <20261215114130.455776-1-christoph.steiger@siemens.com>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: FR4P281CA0383.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f7::6) To AM4PR10MB9423.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:6cf::9)
Return-Path: christoph.steiger@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM4PR10MB9423:EE_|GVXPR10MB6007:EE_
X-MS-PublicTrafficType: Email
client-request-id: 02767edf-fb96-4015-8513-c0ae2daef70c
request-id: 43cc8583-88fe-406a-2dbd-08df5aa0679a
X-MS-Office365-Filtering-Correlation-Id: 43cc8583-88fe-406a-2dbd-08df5aa0679a
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|55112099003|22082099003|261022075727099003|261022105027099003|10067099003|261026140227099003|261026121527099003|261022115727099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|9063799003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: oClOMV+inVdxLKflqDaUcNmey35NcFSX7armT26J3Vhe7CAifMQe4++bN4G8oe1efwgDVm0xYsCRQaN7TF8jYUOmM0+rTR4l9YMdf+Lak6qINFA2Fy0WubyiuLDJHX/803WfGijbcwCE+YlsZF4stslGXJhD7tT255JgYN6NvSxwRKJ3csQaPLnKzqVjLQUoHM458TR7RfEiFrmid1lahHQsATaqEArDY19wqJdiErhb4cz1A14D9phzdzqpIrkO0Zp85XL7t25Rdgoz9DHB8BsKbxFAJJlKUp8rQAaA0gJHI8aMNqIemz6MDwBHy2mSRuw8CHczpnutRSf8d1G7utYa7Y71HSMb0e1q4w5SD5tMMoTFdh20Wtw0ja0qlxxyOJCBiqfeRmXiK0MXYbSMNEMuD361EBRiimHs7F5xtYg5CblDCkgT4Jl9fA5xt/7+dEZESwkh5vrWASIeMGSbdR0/f4Pf/4xYRWqrBnM9JMuLC6Cn2WdW6yYWUl54spV/Y1irJGz8XKqxpj656h3Wgeu/yUUX16CUt6yXEbUUb10FFQJteLh+Kul3yzD7rgh8yYunsqS0wfiIIXa2ux01smnwlsmueZFTcn74W7DL1YyAyQC0+jIx9jq+dHNxQ02d6945chwbf7IqhjADbjqYk0GmiyF/6SdG5GQWI0zagg4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(55112099003)(22082099003)(261022075727099003)(261022105027099003)(10067099003)(261026140227099003)(261026121527099003)(261022115727099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(9063799003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?oti0h40bbAsGvPLgCQN/y+CyaHRpDLQgo+BIXjhDb6YXZo6yxi0fBPwjPv3f?=
 =?us-ascii?Q?amGTrKAv59y4pFfQvySSSvVTKEXmA9ZVTncV7VmQJe+7fNcoewDyS/Iiw7MF?=
 =?us-ascii?Q?7uPZfCsbr0QmV5lLbpSm9pEmSm3Kh3kVgrFu61Md/FWp0GfzI6KbbvN0DvvD?=
 =?us-ascii?Q?7dyMJMZI1HbzClEXBWgpOdwfNxGc6h0n7MMU260lAKBiwHiGxtBN+mN7h1FR?=
 =?us-ascii?Q?kMfgTugY18Uu/kQBncnNdmtiNlf4VOrB28sIwTyM7oIYn+ujBFnDUdhxvrin?=
 =?us-ascii?Q?aXehNoZMzovQ9zW+EbL7wG2fuML1q5ZW3BYoGbQkDfPamhNhzvgE7aGExpp2?=
 =?us-ascii?Q?uSHHHd6q7ckhq0mAtAv8BrohoG092QgfOuCjLiaWm74450oUSGG341R329XN?=
 =?us-ascii?Q?oiNfF4OC7XR2ugNijp1K12UHNIneIHaJMBIYELuO0y5uXuveWoPauYU6axz3?=
 =?us-ascii?Q?z6mvS7OGtlFkg8af3P6dk6xaNo8+VZHEXRzlboLqms282ZmFpwwqwRs+EbtC?=
 =?us-ascii?Q?eyuF5lSvA5yEflNmuhYG791gyeE0xfSy79F/bxSZrvLZd1EEjhFr0PQeBkqh?=
 =?us-ascii?Q?v149SifaNJ7Zxkc9Fs2n1fO9lDfuNbKm+RDakBiInbJinlbciNpq3sbqOUGL?=
 =?us-ascii?Q?XAv8Mp9fA8MkK6VFeS7FdX12jq1tmHvVvSiZKg9wxUUZIyQ2QhEboJoKsboR?=
 =?us-ascii?Q?1L/JKie4aeplMjhpTBfXhjHUE+uyK+0lvsT1a6SBN1C0aY3Cc1mSimPVggjE?=
 =?us-ascii?Q?Ohr1gDhBFmCm5FrInDFHwH1ej3qXEUbr4akADlAiFzodKOApVTQ5bQIvXE32?=
 =?us-ascii?Q?Aa+IllX0KbFheyXXcCgdObT9TP92Ay6ddLizxFnAWUTq74Y8CsSZXXJD+Usa?=
 =?us-ascii?Q?HfH61ayyHILBNQTXbExTh9jpkAVevBOqC/rf6wilG6dPvkBfjc/owugW1Wnm?=
 =?us-ascii?Q?eqd/017gIZtQCnpxmA4mBqyv492LqH4ZhgKK2BKS2o4RIYSV6SlaQCaYfCfC?=
 =?us-ascii?Q?nDvsVrT1FWUvVFAn0E3fOdST0E2fEskj1k5XXqnw0w89ogM3F/4pJXozu5uq?=
 =?us-ascii?Q?/GYw883Vohg10Co5sJgbz5/VD9JkiU7hYhu0vy3x2PmB91nYNPgLWwq2eq60?=
 =?us-ascii?Q?qGQmOjJdCMRbHOB3hD8MAdGCNYcv7qUNJM+TPQI3NlO4f02A6832O2rPQppH?=
 =?us-ascii?Q?a69Wg2fF1TIidml7F77wClZWWsOzlwzPuf/KKl+/lPBsxHMzc0SQOnR7PjSp?=
 =?us-ascii?Q?B1p93g2BmOmXzXXQR4pArFDa6JGHYhIhqXqYeTijdg3CwNs2AJ6AkC7GnnCc?=
 =?us-ascii?Q?n2icz/T34vhZNtc94V3dTjANyjgExk0UlTCU9yxBCflIPF0jAdyovT7JP/IS?=
 =?us-ascii?Q?ALgrUA1g9Q2gBDRhYEkCxICPC25oFeFH74+ia0hMnWjjdpeUPNEcyyAt8www?=
 =?us-ascii?Q?4E7cAERzW6pClrwennv6+Q/WGn030Ya0U1nYHe/mBxH5PuHd2TYH32TP2Whh?=
 =?us-ascii?Q?yo9H2dQiZBV4KDtfx9BziGaBYtZJtkViiMza+LolBzBXBhQ3F9Fs3CToVgkX?=
 =?us-ascii?Q?PW5tfOsubVKCwUttR7Y2Sb0ptuOJvUewsqvgOeSSsqeBoVDONeBUeMVEeNia?=
 =?us-ascii?Q?+lhcXMaZzMRO+oXqfXtQKXs2TUcVjhXQfFh0ccD5R8nuwtXiUtXMMXAH+/zE?=
 =?us-ascii?Q?PxlvdsY+k6BQROizkYemGR+BDP2v2B/wKfqRdEUOBByK+fGBgdYGwAybVwxZ?=
 =?us-ascii?Q?s6u5EZRJM7/1qcLr/POGmd+MFsaXzSQ=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 43cc8583-88fe-406a-2dbd-08df5aa0679a
X-MS-Exchange-CrossTenant-AuthSource: AM4PR10MB9423.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 11:41:49.1644
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9AtB0csnCLpizi9SJ7s98+1CH591quY0/mJwsL90EGRcRhsU8xZHfKc9cbDYAFqqIPn6qk8fIqbolT7qY3YCpXJi9lwmtB5ryNnqVDrKBFI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB6007
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 15 Dec 2026 11:41:56 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25402
Content-Type: text/plain; charset="utf-8"

The script uses the kernel vulnerabilities as released by the kernel
security team in vulns [1]. We use this instead of cip-kernel-sec, as
the script requires affected file information, which is currently not
included in the issues tracked in cip-kernel-sec.

This also means the version checks are only run against stable trees.
This is not a problem for kernels that still have stable branches that
are not EOL. For 4.19 and 5.10 it will probably yield some false
positives.

The script does also not consider file renames. The affected files are
always at the point-in-time of the fix, if a file was renamed somewhere
between our kernel and the fixing commit, we might emit false negatives.
This is problematic, but the problem is less pronounced the newer the
kernel. Fixing it would require more information about the kernel tree
and history, which we currently do not have.

Signed-off-by: Christoph Steiger <christoph.steiger@siemens.com>
---
 scripts/sbom/check_sbom_cves.py | 252 ++++++++++++++++++++++++++++++++
 1 file changed, 252 insertions(+)
 create mode 100755 scripts/sbom/check_sbom_cves.py

diff --git a/scripts/sbom/check_sbom_cves.py b/scripts/sbom/check_sbom_cves=
.py
new file mode 100755
index 0000000..8d7bfdb
--- /dev/null
+++ b/scripts/sbom/check_sbom_cves.py
@@ -0,0 +1,252 @@
+#!/usr/bin/env python3
+"""Match kernel source files from an SPDX 3 SBOM against kernel CVE record=
s.
+
+The CVE records are read from the kernel vulns repository (default: ./vuln=
s).
+A CVE matches an SBOM file when the file path appears in the CVE's
+containers.{cna,adp}.affected[].programFiles list.
+"""
+
+import argparse
+import glob
+import json
+import os
+from pathlib import Path
+import re
+import sys
+from collections import defaultdict
+
+DEFAULT_SBOM_GLOB =3D "build/tmp/deploy/images/*/*sbom-source.spdx.json"
+DEFAULT_VULNS_DIR =3D "vulns"
+KERNEL_BOILERPLATE =3D "In the Linux kernel, the following vulnerability h=
as been resolved"
+VERSION_RE =3D re.compile(r"^\d+(\.\d+)*(-rc\d+)?$")
+
+
+def find_default_sbom():
+    matches =3D sorted(glob.glob(DEFAULT_SBOM_GLOB))
+    if not matches:
+        sys.exit(f"No SBOM found matching {DEFAULT_SBOM_GLOB}; use --sbom"=
)
+    if len(matches) > 1:
+        sys.exit("Multiple SBOMs found, select one with --sbom:\n  " + "\n=
  ".join(matches))
+    return matches[0]
+
+
+def load_sbom_files(path):
+    """Return {relative_path: sha256 or None} for source files in an SPDX =
3 JSON-LD SBOM."""
+    with open(path, encoding=3D"utf-8") as fh:
+        graph =3D json.load(fh)["@graph"]
+
+    files =3D {}
+    for elem in graph:
+        if elem.get("type") !=3D "software_File":
+            continue
+        if elem.get("software_fileKind") =3D=3D "directory":
+            continue
+        name =3D elem.get("name")
+        if not name:
+            continue
+        sha256 =3D None
+        for h in elem.get("verifiedUsing", []) or []:
+            if h.get("algorithm") =3D=3D "sha256":
+                sha256 =3D h.get("hashValue")
+        files[name.lstrip("./")] =3D sha256
+    return files
+
+
+def load_cve_index(vulns_dir, states):
+    """Return {program_file: {cve_id: {"summary": str, "blocks": [affected=
_block, ...]}}}."""
+    index =3D defaultdict(dict)
+    parse_errors =3D 0
+
+    for state in states:
+        pattern =3D os.path.join(vulns_dir, state, "*", "CVE-*.json")
+        for cve_path in glob.glob(pattern):
+            try:
+                with open(cve_path, encoding=3D"utf-8") as fh:
+                    record =3D json.load(fh)
+            except (OSError, json.JSONDecodeError):
+                parse_errors +=3D 1
+                continue
+
+            cve_id =3D record.get("cveMetadata", {}).get("cveId") or os.pa=
th.basename(cve_path)[:-5]
+            containers =3D record.get("containers", {})
+            cna =3D containers.get("cna", {})
+            summary =3D ""
+            for desc in cna.get("descriptions", []) or []:
+                if desc.get("lang", "en").startswith("en"):
+                    lines =3D [l.strip() for l in desc.get("value", "").sp=
litlines() if l.strip()]
+                    lines =3D [l for l in lines if not l.startswith(KERNEL=
_BOILERPLATE)]
+                    summary =3D lines[0][:120] if lines else ""
+                    break
+
+            for container in [cna] + list(containers.get("adp", []) or [])=
:
+                for affected in container.get("affected", []) or []:
+                    for prog in affected.get("programFiles", []) or []:
+                        entry =3D index[prog.lstrip("./")].setdefault(
+                            cve_id, {"summary": summary, "blocks": []}
+                        )
+                        entry["blocks"].append(affected)
+
+    if parse_errors:
+        print(f"warning: {parse_errors} CVE files could not be parsed", fi=
le=3Dsys.stderr)
+    return index
+
+
+def version_key(text):
+    """Comparable tuple for a kernel version such as '6.12.5' or '7.4-rc1'=
 (rc sorts before release)."""
+    match =3D re.match(r"^(\d+(?:\.\d+)*)(?:-rc(\d+))?$", text)
+    parts =3D tuple(int(p) for p in match.group(1).split("."))
+    parts +=3D (0,) * (6 - len(parts))
+    return parts + ((0, int(match.group(2))) if match.group(2) else (1, 0)=
)
+
+
+def entry_applies(kver, entry):
+    """Return True/False if a version entry covers kver, None if it cannot=
 be evaluated (git hashes)."""
+    start =3D entry.get("version", "")
+    upper =3D entry.get("lessThan")
+    upper_eq =3D entry.get("lessThanOrEqual")
+    if not VERSION_RE.match(start):
+        return None
+    if upper is not None and not VERSION_RE.match(upper):
+        return None
+    if upper_eq is not None and upper_eq !=3D "*" and not VERSION_RE.match=
(upper_eq.removesuffix(".*")):
+        return None
+
+    kv =3D version_key(kver)
+    if kv < version_key(start):
+        return False
+    if upper_eq is None and upper is None:
+        return kv =3D=3D version_key(start)
+    if upper is not None:
+        return kv < version_key(upper)
+    if upper_eq =3D=3D "*":
+        return True
+    if upper_eq.endswith(".*"):
+        prefix =3D version_key(upper_eq[:-2])
+        n =3D len(upper_eq[:-2].split("."))
+        return kv[:n] =3D=3D prefix[:n]
+    return kv <=3D version_key(upper_eq)
+
+
+def block_status(kver, block):
+    """Return 'affected', 'unaffected' or 'unknown' for one affected block=
 at kver."""
+    matches =3D []
+    has_unevaluable =3D False
+    for entry in block.get("versions", []) or []:
+        applies =3D entry_applies(kver, entry)
+        if applies is None:
+            has_unevaluable =3D True
+        elif applies:
+            matches.append(entry)
+
+    if matches:
+        # The most recent starting version wins; ties resolve to affected.
+        matches.sort(key=3Dlambda e: (version_key(e["version"]), e.get("st=
atus") =3D=3D "affected"), reverse=3DTrue)
+        return matches[0].get("status", "unknown")
+    if has_unevaluable:
+        return "unknown"
+    return block.get("defaultStatus", "unknown")
+
+
+def combine(statuses):
+    statuses =3D list(statuses)
+    if "affected" in statuses:
+        return "affected"
+    if "unaffected" in statuses:
+        return "unaffected"
+    return "unknown"
+
+
+def evaluate_cve(kver, cve_entry):
+    """Overall status of a CVE for one SBOM file, from all blocks listing =
that file."""
+    return combine(block_status(kver, b) for b in cve_entry["blocks"])
+
+
+def kernel_version_from_name(sbom_path):
+    match =3D re.search(r"-(\d+(?:\.\d+)+(?:-\w+)?)-sbom", os.path.basenam=
e(sbom_path))
+    return match.group(1) if match else None
+
+
+def base_version(kver):
+    """Upstream part of a kernel version, e.g. '6.12.120' for '6.12.120-ci=
p37'."""
+    return re.match(r"^\d+(?:\.\d+)*(?:-rc\d+)?", kver).group(0)
+
+
+def main():
+    parser =3D argparse.ArgumentParser(description=3D__doc__, formatter_cl=
ass=3Dargparse.RawDescriptionHelpFormatter)
+    parser.add_argument("--sbom", help=3D"SPDX 3 JSON-LD SBOM (default: au=
to-detect under build/tmp/deploy/images)")
+    parser.add_argument("--vulns", default=3DDEFAULT_VULNS_DIR, help=3D"pa=
th to vulns directory (default: %(default)s)")
+    parser.add_argument(
+        "--states",
+        nargs=3D"+",
+        default=3D["published"],
+        help=3D"CVE state directories to search (default: published)",
+    )
+    parser.add_argument("--kernel-version", help=3D"kernel version to eval=
uate (default: parsed from the SBOM file name)")
+    parser.add_argument("--json", metavar=3D"FILE", help=3D"also write the=
 CVE report as JSON to FILE")
+    args =3D parser.parse_args()
+
+    sbom_path =3D args.sbom or find_default_sbom()
+    kver =3D args.kernel_version or kernel_version_from_name(sbom_path)
+    if not kver or not VERSION_RE.match(base_version(kver)):
+        sys.exit("Cannot determine kernel version; use --kernel-version")
+    sbom_files =3D load_sbom_files(sbom_path)
+    vulns_path =3D Path(args.vulns)
+    if not vulns_path.exists():
+        sys.exit(f"Missing kernel vulnerability directory: {args.vulns}\n =
Clone it from git://git.kernel.org/pub/scm/linux/security/vulns.git\n and/o=
r provide its location with the --vulns option")
+    cve_index =3D load_cve_index(vulns_path / "cve", args.states)
+
+    base =3D base_version(kver)
+    report =3D defaultdict(lambda: {"summary": "", "status": "unknown", "f=
iles": {}})
+    for path in sorted(sbom_files):
+        for cve_id, cve_entry in cve_index.get(path, {}).items():
+            status =3D evaluate_cve(base, cve_entry)
+            cve =3D report[cve_id]
+            cve["summary"] =3D cve_entry["summary"]
+            cve["files"][path] =3D status
+
+    for cve in report.values():
+        cve["status"] =3D combine(cve["files"].values())
+
+    counts =3D defaultdict(int)
+    for cve in report.values():
+        counts[cve["status"]] +=3D 1
+
+    print(f"SBOM:          {sbom_path}")
+    print(f"Kernel version: {kver}")
+    print(f"SBOM files:    {len(sbom_files)}")
+    print(f"CVEs matched:  {len(report)} (states: {', '.join(args.states)}=
)")
+    print(f"  affected:    {counts['affected']}")
+    print(f"  unaffected:  {counts['unaffected']}")
+    print(f"  unknown:     {counts['unknown']}\n")
+
+    for cve_id in sorted(report):
+        cve =3D report[cve_id]
+        if cve["status"] !=3D "affected":
+            continue
+        print(f"{cve_id}: {cve['summary']}")
+        for path, status in sorted(cve["files"].items()):
+            if status =3D=3D "affected":
+                print(f"  {path}")
+
+    if args.json:
+        out =3D {
+            "sbom": sbom_path,
+            "kernel_version": kver,
+            "states": args.states,
+            "cves": [
+                {
+                    "cve": cve_id,
+                    "summary": cve["summary"],
+                    "status": cve["status"],
+                    "files": dict(sorted(cve["files"].items())),
+                }
+                for cve_id, cve in sorted(report.items())
+            ],
+        }
+        with open(args.json, "w", encoding=3D"utf-8") as fh:
+            json.dump(out, fh, indent=3D2)
+        print(f"\nJSON written to {args.json}")
+
+
+if __name__ =3D=3D "__main__":
+    main()
--=20
2.47.3

