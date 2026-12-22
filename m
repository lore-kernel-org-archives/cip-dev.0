Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.66])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.74825.1797947670878620890
 for <cip-dev@lists.cip-project.org>;
 Tue, 22 Dec 2026 05:54:31 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=Bb1YxDvg;
 spf=pass (domain: siemens.com, ip: 52.101.69.66, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mWuVPY/tPrYl9xS740xg8pa4i7NijJaClpw2A3wSoI4M5ELrkuePB8bkzd0fLsvWgMvTG3purrWGPgnNwCLvdsDl996TQu6wCsdcJfPfQ1f1WU53KWpzci7mB60uIaM1filaGgozxYpl6ZU4ci5WGTqVEyp9pZRYmdodyqzgw+FH6+yChKtDWJJ8Kjrnl8M+C2kblTI0SmNEKprWQ10DXj59cMVMPQ3E6BfHedIl0LyXorcyRVRbq4qGOFW8Xyz23EiyLNN1sXpcLhO6vjtLTzEKtzgyiLG4AuY7VRtuYMkdkRLjZaoKUgB82+E7I0G9wSo9k1an0jYv/R3RLVy7Mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pbQLXOgL2cVqoLsVpnzjNuqUzH9TrQHXvaSo/YEzVe8=;
 b=EO9f/xjGx8QYsNKQZ29RiPJCwS73fE/u/MXwnCbIj54GENY5ekqhTFKaTokaRQIhHcR2IMWZFwDxE0nuwqrAaUVOP2CqoNaz74RgPUX9DBGl9OaLA3mxVdlzNs1WO7OSouCujcDkYfx3/9CT/Fbh/hLk8j6Uz5np8B/nDJc+jusmqF0VHO3u0pg7iAjh2l4Y+RDG7k+m8JcN7CmDJPsrkIEAo4QIeCfVVNEeunDCc9tNCsrF4UkDyEA3pMfDZK3SKeLkNRoRYqZkBKvg8mLU92ac5yzlak6JUi+FmIq6IeDL5YPpOjKgkfFlKpO2bA5JLK1cR6oFa+jrk5a7PnBUrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pbQLXOgL2cVqoLsVpnzjNuqUzH9TrQHXvaSo/YEzVe8=;
 b=Bb1YxDvg3SBpimi7kakMgk9t6+CR9YzYkGF3/CotldUm5cWF6UdN/x4WmcEtk+hVTVpaSQJahYXa+AKk6NNuOVJDdxlnFbtK+TTKPUoHGdJt8BbjuyJQ4voZg4cMX0j7sZmiiloFsj5mLfbqRU8uK9JWjTNl6HeCN+4aNlyxeukX5mMAHUq/SUjTugQkLYuKgFjExJr4uHVZc5fg3pw7sr+uBC/PeOMMzbdG0mxt+zP/KlVnYfs/SlMe542TpnRNQjFaUJPBRCwdM3PWno49DU5EaDKRQy9XqFwkzd56l6bQ8aK8oFrWoGwPjdSWGvzVZhXZYAYImByovRAwOr2aBQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by DB8PR10MB3290.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 22 Dec
 2026 13:54:27 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%2]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 13:54:27 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: cip-dev@lists.cip-project.org
CC: jan.kiszka@siemens.com
Subject: [cip-dev][isar-cip-core][PATCH v2] Check for sign_script with exec_cmd
Date: Tue, 22 Dec 2026 14:54:19 +0100
Message-ID: <20261222135419.247944-1-quirin.gylstorff@siemens.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: FR3P281CA0158.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a2::8) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::12)
Return-Path: quirin.gylstorff@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|DB8PR10MB3290:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0021e019-771e-4aef-b98b-328b6960442e
request-id: a94a2ceb-833a-4bc5-66bc-08df603317aa
X-MS-Office365-Filtering-Correlation-Id: a94a2ceb-833a-4bc5-66bc-08df603317aa
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|6133799003|18002099003|55112099003|10067099003|261021123027099003|261009223027099003|261021121427099003|261022115727099003|261022075727099003|261102123227099003|261026140227099003|261022105027099003|261026121527099003|261028144727099003|56012099006|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info: 8/p0HbFzcuzUCE8zvdYRBay/hv2ik1bFOUj2UIkDLYwBHiRHUqep7GouA4CgFZSBdp4xoZbOz+yVxBilB7cDu0sgYzj2AnpRZgGcH5qTMd49I2LwF+uEbD2Y4rqyl1pDK+LtHnbE5ynDNeg0oP2GadqwgxM1l+XcdxmxuzIpKC4jYVaAuk3+2jadsSDeayQbatff6ag0n6omwPz9zCeZnlamV2WWaLpDyBqJ6ct+kUIY1HtmmDwxC4MJ5cp8Q04EbQzV2YxymdNpsurRFpzzSe/GNI280UBftLL5g5xuy0g1D4xMahefCPJI2y0fV+fLZp8p+be7JcpFHICpy/olVeqfSvW5AfkzX4PQUQwfqPhKIrxa/0EU6QK3xIwxXf1eak1hkXLeDdEbaTz78NR4T0IgT3OPO+l5B5bBVYMzMBU2ja2cQqwEtifD44kq8EVozak14x68QOFydJInbQIb9TJL+IZ249OBr6fR07RbbsmuA3IBKZp1OpXLgK+Dspy7T1njnHW6505htMQ8h20CaUDMUs6bss9T1KvplyDpgl8TQBWzkGN2OnNIa8KeIlP63YDRX00OZDephMc3UmuepW0K/0sfkmIg4s8Y3Tz3NpCwK3ZhUeuVA7seg2OqoomAxb9AxjWYXgoNKQVKkEeEWzcRlDLMW6W5znW0/CAUsK0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(6133799003)(18002099003)(55112099003)(10067099003)(261021123027099003)(261009223027099003)(261021121427099003)(261022115727099003)(261022075727099003)(261102123227099003)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(56012099006)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?31v29DsN6IJPfTKxA9lpAH7ZTiWUSyP/GO1p/E2EZPbwBeIIb8ztsC2OYuJh?=
 =?us-ascii?Q?WzIo18c5pt+zAKBElbzRQveAPy0VERJ0iGpxKCQUULAh6VGq1Lowyrx7RBW3?=
 =?us-ascii?Q?QhQQWEutd9kCE0WjGZrmo88lCqeeKB7s5W1SUGP5YAtwtn/GUP3zZkuhlLk6?=
 =?us-ascii?Q?H1+5exGqyMqDekhDjNDs+myqDww7I7UcynfWURHadJ5U0z8zSvBwk9l0w6kT?=
 =?us-ascii?Q?aJRCONvnQy+JI7pkMJyxKxGOobmkLqu91sghfC5XxsNv884kag2v8Ny2uq6x?=
 =?us-ascii?Q?JaHchXXU420rtv6yhBFIatGT8/wTZ8Qbvwc9PdW7UppeDKshdFiRIm9zQ4NM?=
 =?us-ascii?Q?g75o5Fk3HGfkeDZLWk8jkZIi2jK0Rl9D+bXKuobwz8zP/GakyjeCIsFlBTc9?=
 =?us-ascii?Q?xVLU27nNknSZH1YDmtueT5y2wQG6hR0H2twn2dluGkPVgsJ555cMnTZ9KjkX?=
 =?us-ascii?Q?6oTQwYfDZ49eH2RJ7253ZarJcdai08CjldK6P0fYutuWeXSgb8qVAZMzhTMj?=
 =?us-ascii?Q?twTvMzfj0vbnEv9Y0peI6+maRSkvepMtxTR7Hs6KT+UfH/IZjc1SMaJemYoL?=
 =?us-ascii?Q?KllH6pskdvBXxCnVRFlE/gnLvjGHLCANmQzwfDGPFymWNV3eKwJngaW9ofyj?=
 =?us-ascii?Q?UL1gWvJYNgz7v1uuLSnTK1oAUP3dLJv9jlDHLjt8XdJS76E6k0w/hJFDNVM4?=
 =?us-ascii?Q?0HeUaUpooBePMfAGc/um+/sE+cXAGEcc6/o397LkrV2Ns43UzuAK5V/8ZA94?=
 =?us-ascii?Q?69PbmxPbsRWvOCuMjJcXTc0WXFLSvr/+LrEUKW6z/rfwa8vyI3w1vo6lchDy?=
 =?us-ascii?Q?Vse+TkKL35KRZZ4wZnc9Ih2C4qTCjNYRobF7HrsAJoNTLdaHB4fqYtsI66s/?=
 =?us-ascii?Q?FiZzmDLMmiAuWZBDLZaAzBZn1fk9oHn5H1tLcu7CdRwUiUBcvr8CFx/vtPaS?=
 =?us-ascii?Q?E4g303SochlVN9upmvhslN3LGuLI5AHrmqnEtXD6PfGCkJqN3C3e3XyXaU/R?=
 =?us-ascii?Q?y3LsVWuFRS+fZOhxb/TCSeUW8cM38906Pd+d/BP+jKAbdvaLSVUgHPSM4Xni?=
 =?us-ascii?Q?osy3iY+EdQgg4oYQ7JT+e5zi0ceG5BtfDwssFas6mrqkXD2D8uIqX5c/DePA?=
 =?us-ascii?Q?uzKYWx0TIsC75glu16WBu5Rt67speR2Om6CnwtTGSI2TFB13axdVnswn6h83?=
 =?us-ascii?Q?0S1Pgr9htgHA4JOrxugbRxpmG+ozay6DI4sxs1dUbURQXVIQprEIOe7dsZjs?=
 =?us-ascii?Q?O9R0ZNUmVsgPEZSa1nLUek4R5aEaVpe7SCt6fSX/xq7A/ozUp32mLFl7jHbm?=
 =?us-ascii?Q?N/XwCVwX3P0AKy0wMEtZJgxuR1COGV9fFHgrg1j6RL3SeY3Z63g3W9agN+ke?=
 =?us-ascii?Q?QGsXM6fzgRgN2wcmAWeHBopD+Gq64Zo6KCOa1UWut8RP3mblprunYE9WSa9X?=
 =?us-ascii?Q?8i/U0Sh46Mg591/6OQrKK0secC/g1Fk/KUGDLvkuq+t/YDVemssMrdLbuEMb?=
 =?us-ascii?Q?ez1pJ1LAqU5cNSBPjv2e+gbHeBi21JPrdjrFpvyCQ0sGsVwqGKBQ1dMhKfCs?=
 =?us-ascii?Q?PEGcYsuf50UlqhWOYbZpgoozQm+1gvDgM/1W4pLw+wzKrORcjBAh8qvbcswG?=
 =?us-ascii?Q?lGda8KOyzgVOrRBrr0+IbCsiSv9Y0zYufPu3HR1aaDT2pYfM5dkOB0Zk2odZ?=
 =?us-ascii?Q?md+/o02M7epPtouBLk0toMx/qU1oHGPjOGryNRZIMu0dDS7/59gK6wWiW2AE?=
 =?us-ascii?Q?NEJ2MQ5YPwFBu7wuzxHsNqYeUBrBMHw=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a94a2ceb-833a-4bc5-66bc-08df603317aa
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 13:54:26.9974
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yOMW4Bv+pHqOYRIT7iRLx6mHU2nMrjSXMOr96ghrZFHe3LWyo0NBkwFS7CC2mmvbE30JCQ6AwsEyeUDnXEI/m7IxDMYSu0qZ/98Ws/rINW4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR10MB3290
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 22 Dec 2026 13:54:40 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25461
Content-Type: text/plain; charset="utf-8"

This is in preparation for moving wic to the host as os.path does
not check the native rootfs and therefore the following error occurs:

| INFO: Creating image(s)...
|
| ERROR: Could not find script /usr/bin/sign_secure_image.sh
ERROR: Task (/work/build/../../repo/recipes-core/images/cip-core-image-secu=
rity.bb:do_image_wic) failed with exit code '1'
NOTE: Tasks Summary: Attempted 370 tasks of which 312 didn't need to be rer=
un and 1 failed.

`exec_cmd` was used to allow compatibility with Isar < 1.2 and the new
bitbake 2.8 version.

Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
---

Changes since v1:
 - use exec_native_cmd instead of exec_cmd to check for the sign_script in =
the native sysroot
   this has currently no impact on as exec_cmd also checks the
   native_sysroot but it is more explicit and future proof to use exec_nati=
ve_cmd
 - drop whitespace at end of file

 .../wic/plugins/source/efibootguard-boot.py   | 29 +++++++++++--------
 .../wic/plugins/source/efibootguard-efi.py    | 21 +++++++++-----
 2 files changed, 30 insertions(+), 20 deletions(-)

diff --git a/scripts/lib/wic/plugins/source/efibootguard-boot.py b/scripts/=
lib/wic/plugins/source/efibootguard-boot.py
index ca97d7d7..bc11b378 100644
--- a/scripts/lib/wic/plugins/source/efibootguard-boot.py
+++ b/scripts/lib/wic/plugins/source/efibootguard-boot.py
@@ -37,7 +37,7 @@ import logging
 msger =3D logging.getLogger('wic')
=20
 from wic.pluginbase import SourcePlugin
-from wic.misc import exec_cmd, get_bitbake_var, BOOTDD_EXTRA_SPACE
+from wic.misc import exec_cmd, exec_native_cmd, get_bitbake_var, BOOTDD_EX=
TRA_SPACE
=20
 class EfibootguardBootPlugin(SourcePlugin):
     """
@@ -104,7 +104,8 @@ class EfibootguardBootPlugin(SourcePlugin):
                                                           kernel_image,
                                                           initrd_image,
                                                           dtb_files,
-                                                          source_params)
+                                                          source_params,
+                                                          native_sysroot)
             boot_files.append(boot_image)
         else:
             if dtb_files:
@@ -136,7 +137,7 @@ class EfibootguardBootPlugin(SourcePlugin):
                 source_params.get("revision", 1),
                 wdog_timeout
             )
-        exec_cmd(config_cmd, True)
+        exec_native_cmd(config_cmd, native_sysroot)
         os.chdir(cwd)
=20
         boot_files =3D list(filter(None, boot_files))
@@ -216,7 +217,7 @@ class EfibootguardBootPlugin(SourcePlugin):
     @classmethod
     def _create_unified_kernel_image(cls, rootfs_dir, cr_workdir, cmdline,
                                      deploy_dir, kernel_image, initrd_imag=
e,
-                                     dtb_files, source_params):
+                                     dtb_files, source_params, native_sysr=
oot):
         efiarch =3D get_bitbake_var("EFI_ARCH")
         if not efiarch:
             msger.error("Bitbake variable 'EFI_ARCH' not set, exiting\n")
@@ -249,23 +250,27 @@ class EfibootguardBootPlugin(SourcePlugin):
                 cmd +=3D ' -d {deploy_dir}/{dtb_file}'.format(
                     deploy_dir=3Ddeploy_dir,
                     dtb_file=3Dos.path.basename(dtb))
-        exec_cmd(cmd, as_shell=3DTrue)
+        exec_native_cmd(cmd, native_sysroot)
=20
-        cls._sign_file(signee=3Duefi_kernel_file, source_params=3Dsource_p=
arams)
+        cls._sign_file(signee=3Duefi_kernel_file, source_params=3Dsource_p=
arams,
+                       native_sysroot=3Dnative_sysroot)
=20
         return uefi_kernel_name
=20
     @classmethod
-    def _sign_file(cls, signee, source_params):
+    def _sign_file(cls, signee, source_params, native_sysroot):
         sign_script =3D source_params.get("signwith")
-        if sign_script and os.path.exists(sign_script):
+        if sign_script:
+            try:
+                check_for_sign_script_cmd =3D f"test -f {sign_script}"
+                exec_cmd(check_for_sign_script_cmd, as_shell=3DTrue)
+            except WicError:
+                msger.error("Could not find script %s", sign_script)
+                exit(1)
             msger.info("sign with script %s", sign_script)
             orig_signee =3D signee + ".unsigned"
             os.rename(signee, orig_signee)
             sign_cmd =3D "{sign_script} {orig_signee} {signee}"\
                 .format(sign_script=3Dsign_script, orig_signee=3Dorig_sign=
ee,
                         signee=3Dsignee)
-            exec_cmd(sign_cmd)
-        elif sign_script and not os.path.exists(sign_script):
-            msger.error("Could not find script %s", sign_script)
-            exit(1)
+            exec_native_cmd(sign_cmd, native_sysroot)
diff --git a/scripts/lib/wic/plugins/source/efibootguard-efi.py b/scripts/l=
ib/wic/plugins/source/efibootguard-efi.py
index f84c61a7..f62a82e9 100644
--- a/scripts/lib/wic/plugins/source/efibootguard-efi.py
+++ b/scripts/lib/wic/plugins/source/efibootguard-efi.py
@@ -38,7 +38,7 @@ msger =3D logging.getLogger('wic')
=20
 from wic import WicError
 from wic.pluginbase import SourcePlugin
-from wic.misc import exec_cmd, get_bitbake_var, BOOTDD_EXTRA_SPACE
+from wic.misc import exec_cmd, exec_native_cmd, get_bitbake_var, BOOTDD_EX=
TRA_SPACE
=20
 class EfibootguardEFIPlugin(SourcePlugin):
     """
@@ -137,7 +137,8 @@ class EfibootguardEFIPlugin(SourcePlugin):
         signed_bootloader =3D cls._sign_file(name,
                                            bootloader,
                                            cr_workdir,
-                                           source_params)
+                                           source_params,
+                                           native_sysroot)
         cp_cmd =3D "cp %s/%s %s/EFI/BOOT/%s" % (cr_workdir,
                                               signed_bootloader,
                                               part_rootfs_dir,
@@ -166,19 +167,23 @@ class EfibootguardEFIPlugin(SourcePlugin):
=20
=20
     @classmethod
-    def _sign_file(cls, name, signee, cr_workdir, source_params):
+    def _sign_file(cls, name, signee, cr_workdir, source_params,
+                   native_sysroot):
         sign_script =3D source_params.get("signwith")
-        if sign_script and os.path.exists(sign_script):
+        if sign_script:
+            try:
+                check_for_sign_script_cmd =3D f"test -f {sign_script}"
+                exec_cmd(check_for_sign_script_cmd, as_shell=3DTrue)
+            except WicError:
+                msger.error("Could not find script %s", sign_script)
+                exit(1)
             work_name =3D name.replace(".efi", ".signed.efi")
             sign_cmd =3D "{sign_script} {signee} \
             {cr_workdir}/{work_name}".format(sign_script=3Dsign_script,
                                              signee=3Dsignee,
                                              cr_workdir=3Dcr_workdir,
                                              work_name=3Dwork_name)
-            exec_cmd(sign_cmd)
-        elif sign_script and not os.path.exists(sign_script):
-            msger.error("Could not find script %s", sign_script)
-            exit(1)
+            exec_native_cmd(sign_cmd, native_sysroot)
         else:
             # if we do nothing copy the signee to the work directory
             work_name =3D name
--=20
2.56.1

