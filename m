Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797290731;
	b=Nx+CGxYTJukVoEylF51sj8y/uHvBFXJHeoNxBq8W5RlXQkUuEobYXfUO6gqQovMaiIof
	 rzn6D/iUXBvn7a5m2EQdWb9/EfDgyRISpbejxX4Vj+xdNGwd/n6JRM9Yqv++uWbwh/u+z
	 uV2ClOvhxmmQOPSfIj12R+cKpXr6SNjiAx4Zc2Vkqvh1U8mVDD5G51C7+9yTfNkaVrfak
	 n2QCyPG+Y/OSzhN/3xTT/ZrpMQVNKILpPnS7LfVf6EXj35C9gPDcMFyyyzv9rXtvuaVQp
	 h1t8lOOfOKEKIC4gOADTdmdEV/wEd+p+Lej7b4HBQC7FpC4pWZLUm/nSiahscsxEisA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290731;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-NVConfidentiality:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=/B4b3IAKfQs+lyva92MqvyGTZ+4mPau7sq5FSxz35SE=;
	b=xO8Sjl/i+FokmnhqKkJyNdGIeJlzO8BeRwrrkGzZeb2uxt+9z/YqLFQ49hMsYxTSNDIv
	 NmlwZSmXYKLAXx5FPUTmyaj1TmU54+FT8qeh0H9+kvlgpGp5SEJY3WzHtsvNNPaRQVsH+
	 zCYZG9lv+DJwthKtLbdKzscZD9oW9g/ksD2uqAw4FHDoIe2IyKL133ilQD85D0iTErws+
	 preDbkt0Ra1SMBqwP04VPqkKrdfk2KXJGqyrEOCJ0RTph+8KyK4tQ6ANUau8IgfiYrPD5
	 9XrzcxxJmkpRFxUJjBjBXNpw9MvWZ7+EhTG365Ly4MNEiFAW3v/XM801qQTz81xstWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=O6ZFterT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.54
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013054.outbound.protection.outlook.com [40.93.201.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E96606A326
	for <nova-gpu@lists.linux.dev>; Mon, 14 Dec 2026 23:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41E96606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=O6ZFterT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jAPMt68a3xx8Pc5kgzDjfXCVr3VMLNfkeK5XOguB9wCSKQaTL9WzU80jy4qjfDUskIPe7mxfw2tjdRFnuIRhCUIjWmq09T2hEmQeab7sg7hrCG+7BCgrNxbVFhNHCkdawQ73Xw+d2pizkLeLphGAGZ54vAqKWBjkd0n9vfs6jarpVaUJew1s0GIEM9++vpWMTmQVEaDYHmLEQmw+UvdYpiqkix6C1jXp3sdyJqeeCd01GUzmLMb2Qvuch7POiuG1Vncxwm8GNK2W8+ct6e4nSnySLVhQlMMpuWyXm+aB1qVP1GKZA2zS9UE75Rxjmbv7A84VUr9V27em0W91/AdTpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/B4b3IAKfQs+lyva92MqvyGTZ+4mPau7sq5FSxz35SE=;
 b=FupDyTJhP1CuBenjzWfYnds0sw9GFqk1008NpzwyRNvShhmS+RZ7fARApOIl77jgdrZNWF8uLxjwMVOXB1nUqfS600ZoQqlFJCRvd+0QTEhQK1ilhMVRiOFiwIbweX85h6UduMfXX6y1q5oWHwF5JqYMppVh/AMS3gncNnrYOY87Unuv0BF+dAjdZ0ZLkpA5hmMkPmrt74RZe+3tlxiJB2RfHLmyM3lPCzhvYgwX5fbxtTQ36POe0nX1vctWKnRaA6LKPnTr22B/INyjYRIa3MbUhj9lfQBulplyB4Wbzk80z73RCDL5FfQDxMLkS2F6L+/C0F1qTXgXDkSmGujERw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/B4b3IAKfQs+lyva92MqvyGTZ+4mPau7sq5FSxz35SE=;
 b=O6ZFterTPTm4o6zq3FNqcxcpkDrKKb4O2QCQvg8Uxo8BYo1dIFjRPM2XRrYaCJyX21heBlVyDXw/gwVi4S0oZ8FrGrYicE7oGoSgKRF9jp9OIGT31yMd4XKfPkbRJfiI/PDmeYqeH0y+4fgL+HVuLPMUXo+EEPsN4lR396leQUaQAEOxhFWG7N2PaEwiXrw5KlKWm4Rl9cmCk1tapLWUyKZz27t8Ko0qZJPOZpEaYSYIlT7z1+0pE8gav25uyipNlzrr9qqaTc/HqimtN9aJR8hgzLIGILYkR7UQWSFdyjisriCkw90FmgUWbY36hrnYjAWwPJPyDzWKls0pH5xc3w==
Received: from PH8PR02CA0051.namprd02.prod.outlook.com (2603:10b6:510:2da::21)
 by CC6PR12MB386350.namprd12.prod.outlook.com (2603:10b6:170:207::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Mon, 14 Dec
 2026 23:25:24 +0000
Received: from MW3PEPF00001657.namprd21.prod.outlook.com
 (2603:10b6:510:2da:cafe::7b) by PH8PR02CA0051.outlook.office365.com
 (2603:10b6:510:2da::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 23:25:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 MW3PEPF00001657.mail.protection.outlook.com (10.167.249.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Mon, 14 Dec 2026 23:25:23 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 15:24:59 -0800
Received: from ttabi.nvidia.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 15:24:58 -0800
From: Timur Tabi <ttabi@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alexandre Courbot
	<acourbot@nvidia.com>, <jhubbard@nvidia.com>, <ecourtney@nvidia.com>,
	<nova-gpu@lists.linux.dev>
Subject: [RFC PATCH 4/4] gpu: nova-core: add a character device for each GPU
Date: Mon, 14 Dec 2026 17:24:00 -0600
Message-ID: <20261214232400.2459837-5-ttabi@nvidia.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214232400.2459837-1-ttabi@nvidia.com>
References: <20261214232400.2459837-1-ttabi@nvidia.com>
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-NVConfidentiality: public
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001657:EE_|CC6PR12MB386350:EE_
X-MS-Office365-Filtering-Correlation-Id: 40c4ea8a-07ba-41a8-83d0-08df5a3986ec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261021123027099003|261022105027099003|261021121427099003|261022075727099003|261026140227099003|261026121527099003|261009223027099003|261102123227099003|261028144727099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	0Ryvp1ygwUr2lgbRAG9W4D75YmRunAh88XdDbWgcGURH/RX2q+oWHC0JpIaSnlgwTvPDr/Zvga+C/JhlF3wBX6SHBx2l4oTSBlE6OESbFdTFlsbIJyIDY+w52dBxYFPLxpCNTxSiHvOM018N7xgQlro5oi66YGi9f9mYrTJg6/0Ry3Lh8PwN3Jcrl/wNxSSeX6Saj3tbJTETA/9w0VjrAOb+0y0B0KJjknqTFx4+wMuGyogwKLmaVZf1KOmhs17e5Fld1RkBRHRlf2W8YJO9Z96gmTmGpf7bTtqxhz6b/SWgxqL/qpEevsP9WdQAEgfhIfzSQGMjPlDuvdCeb41Kao/6T9xK2BUKeG8L9mOWmE8X2WNz77ASsIlO6QPqvUMKKDsqsj6d6q66qKHP0/IOyQwNLH4HTi7lIrklYrlwDLY3jORu5k36JjEKAXX+3jKJTeRn4ZMRkj9u4ojuo/zl1r1EcRe9rx8HejTuMPQv0p7jeMD72epzcG1uirl1T1lOem5nGCNq6qIdKcVhfA/tuXP/b6XDVXYwuo5OtgqhD5rhfrcFes4uW/i+fupbLIS7oLoGRu9JIOD1O94IYqUwwk3BbKofgGypo1KO7xJTojL5sRCDCebfDjlGTBGqNYnYjWOTJsqN8poOWMCUN12mJgVFQauFf6EoWFbnItKb7ks=
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261021123027099003)(261022105027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261026121527099003)(261009223027099003)(261102123227099003)(261028144727099003)(6133799003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ppyywbOpv0mV2GTjO0NSB3Z0vjd2LvpALykDAIdjPBiAovYbLXqVMUb6RULxYunBBRwygjt8zRRdQFKIqRlyNxWWcy78EqqshHR3ERDo4EpxlDz0z+jjCl3V6/tFSoKtBri0sBAKAx2TUJ6FAYFoxiN/1cNc/MqXapit0hrEgpQDYHJ8D2qDynprypiG+7S8gyyFFKAZI0q16UqSxK9pfcT1onJujkNfWhqfvWPJPu46/FV3W0kSzCqasubPKROLyzUOQ/jZNexLHY6AbaNZEqyoxTvM0lYhs/IWedOW4uEplivHLaYG90xtu6xKY6FGFxPyYa2udsS9EB77uWAB7Ij08tEudoYzDj61vfRwLB09qlNxkKyPgnL+S0JKlM531WkSKyyX/CyQPev1SqBcaSANnBoTBUtZCYpcjO7IALx86E/oFRBCmfAcOxZQdhy/
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 23:25:23.2185
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 40c4ea8a-07ba-41a8-83d0-08df5a3986ec
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW3PEPF00001657.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR12MB386350

Create a /dev/nova-coreX misc device that can expose a user-space
API via ioctl commands.

Currently, the ioctl is just a stub.  The actual API has not yet
been defined.  The ioctl handler grabs an Arc<GpuGate> to handle
unexpected unbind while the file is open.  If the acquisition
fails, ENODEV is returned.

Signed-off-by: Timur Tabi <ttabi@nvidia.com>
---
 drivers/gpu/nova-core/driver.rs    |  30 ++++--
 drivers/gpu/nova-core/gate.rs      |   4 -
 drivers/gpu/nova-core/misc.rs      | 148 +++++++++++++++++++++++++++++
 drivers/gpu/nova-core/nova_core.rs |   1 +
 4 files changed, 170 insertions(+), 13 deletions(-)
 create mode 100644 drivers/gpu/nova-core/misc.rs

diff --git a/drivers/gpu/nova-core/driver.rs b/drivers/gpu/nova-core/driver.rs
index 874a98acf83d..2e85e15fff5f 100644
--- a/drivers/gpu/nova-core/driver.rs
+++ b/drivers/gpu/nova-core/driver.rs
@@ -7,6 +7,7 @@
         Core, //
     },
     io::resource,
+    miscdevice::MiscDeviceRegistration,
     pci,
     pci::{
         Class,
@@ -25,16 +26,20 @@
 use crate::{
     api::NovaCoreApi,
     gate::GpuGateOwner,
-    gpu::Gpu, //
+    gpu::Gpu,
+    misc, //
 };
 
-/// Counter for generating unique auxiliary device IDs.
-static AUXILIARY_ID_COUNTER: Atomic<u32> = Atomic::new(0);
+/// Counter for generating unique per-GPU device IDs.
+static DEVICE_ID_COUNTER: Atomic<u32> = Atomic::new(0);
 
 #[pin_data]
 pub(crate) struct NovaCore<'bound> {
-    // Fields are dropped in declaration order: the gate is revoked, which waits
-    // for the users that are still running, and only then is the GPU torn down.
+    // Fields are dropped in declaration order: the character device stops
+    // accepting new opens, then the gate is revoked, which waits for the
+    // ioctls that are still running, and only then is the GPU torn down.
+    #[pin]
+    _misc: MiscDeviceRegistration<misc::NovaCoreMisc>,
     gate: GpuGateOwner,
     #[allow(clippy::type_complexity)]
     _reg: auxiliary::Registration<'bound, ForLt!(NovaCoreApi<'_>)>,
@@ -108,6 +113,10 @@ fn probe<'bound>(
     ) -> impl PinInit<Self::Data<'bound>, Error> + 'bound {
         dev_dbg!(pdev, "Probe Nova Core GPU driver.\n");
 
+        // TODO[XARR]: Use XArray or perhaps IDA for proper ID allocation/recycling. For now, use
+        // a simple atomic counter that never recycles IDs.
+        let id = DEVICE_ID_COUNTER.fetch_add(1, Relaxed);
+
         try_pin_init!(NovaCore {
             _: {
                 pdev.enable_device_mem()?;
@@ -168,10 +177,7 @@ fn probe<'bound>(
                     auxiliary::Registration::new_with_lt(
                         pdev.as_ref(),
                         c"nova-drm",
-                        // TODO[XARR]: Use XArray or perhaps IDA for proper ID
-                        // allocation/recycling. For now, use a simple atomic counter that
-                        // never recycles IDs.
-                        AUXILIARY_ID_COUNTER.fetch_add(1, Relaxed),
+                        id,
                         crate::MODULE_NAME,
                         NovaCoreApi {
                             gpu: api.gpu,
@@ -187,6 +193,12 @@ fn probe<'bound>(
                 // and hence revoked, before anything it points at goes away.
                 unsafe { GpuGateOwner::new(&*core::ptr::from_ref(api)) }?
             },
+
+            _misc <- {
+                // SAFETY: `NovaCore` is dropped when the device is unbound;
+                // i.e. `mem::forget()` is never called on it.
+                unsafe { misc::register(id, gate.handle()) }?
+            },
         })
     }
 }
diff --git a/drivers/gpu/nova-core/gate.rs b/drivers/gpu/nova-core/gate.rs
index 4b8bf79b330e..0216e9181de4 100644
--- a/drivers/gpu/nova-core/gate.rs
+++ b/drivers/gpu/nova-core/gate.rs
@@ -62,8 +62,6 @@ impl GpuGate {
     /// revocation waits for it to finish. Keep it to GPU work and copy to and
     /// from userspace in the caller instead: a faulting copy in here would
     /// stall device unbind for as long as the fault takes.
-    // The character device added by the next patch is the first caller.
-    #[expect(dead_code)]
     pub(crate) fn with_gpu(
         &self,
         f: impl FnOnce(&NovaCoreApi<'_>) -> Result<KVec<u8>>,
@@ -123,8 +121,6 @@ pub(crate) unsafe fn new(api: &NovaCoreApi<'_>) -> Result<Self> {
     }
 
     /// Returns a handle that may be kept alive independently of the GPU.
-    // The character device added by the next patch is the first caller.
-    #[expect(dead_code)]
     pub(crate) fn handle(&self) -> Arc<GpuGate> {
         self.0.clone()
     }
diff --git a/drivers/gpu/nova-core/misc.rs b/drivers/gpu/nova-core/misc.rs
new file mode 100644
index 000000000000..59eb1f171eff
--- /dev/null
+++ b/drivers/gpu/nova-core/misc.rs
@@ -0,0 +1,148 @@
+// SPDX-License-Identifier: GPL-2.0
+
+//! Character device interface of nova-core.
+//!
+//! Every GPU bound by nova-core gets a `/dev/nova-core<N>` node of its own,
+//! where `<N>` is the same index that identifies the GPU's auxiliary devices.
+//!
+//! A file opened here outlives the unbind of the device it was opened on, so
+//! the GPU is reached through a [`GpuGate`] rather than borrowed. The file
+//! operations are stubs otherwise; the uAPI itself is still to be defined.
+
+use kernel::{
+    device::Device,
+    fs::File,
+    ioctl::{
+        _IOC_DIR,
+        _IOC_SIZE, //
+    },
+    miscdevice::{
+        MiscDevice,
+        MiscDeviceOptions,
+        MiscDeviceRegistration, //
+    },
+    prelude::*,
+    sync::{
+        aref::ARef,
+        Arc, //
+    },
+    uaccess::{
+        UserPtr,
+        UserSlice, //
+    },
+    uapi, //
+};
+
+use crate::gate::GpuGate;
+
+/// Data shared by all files opened on the same nova-core device node.
+#[pin_data]
+pub(crate) struct NovaCoreMisc {
+    gate: Arc<GpuGate>,
+}
+
+/// Data of a single open file of a nova-core device node.
+pub(crate) struct NovaCoreMiscFile {
+    /// The device node this file was opened on. Used for logging.
+    dev: ARef<Device>,
+    gate: Arc<GpuGate>,
+}
+
+#[vtable]
+impl MiscDevice for NovaCoreMisc {
+    type File = KBox<NovaCoreMiscFile>;
+
+    fn open(_file: &File, misc: &MiscDeviceRegistration<Self>) -> Result<Self::File> {
+        let dev = ARef::from(misc.device());
+
+        dev_dbg!(dev, "open\n");
+
+        Ok(KBox::new(
+            NovaCoreMiscFile {
+                dev,
+                gate: misc.gate.clone(),
+            },
+            GFP_KERNEL,
+        )?)
+    }
+
+    fn release(data: Self::File, _file: &File) {
+        dev_dbg!(data.dev, "release\n");
+    }
+
+    fn ioctl(data: &NovaCoreMiscFile, _file: &File, cmd: u32, arg: usize) -> Result<isize> {
+        // For simplicity, start by assuming it's an IOWR ioctl call.
+        let (reader, mut writer) =
+            UserSlice::new(UserPtr::from_addr(arg), _IOC_SIZE(cmd)).reader_writer();
+
+        let mut request = KVec::new();
+        // Copy the request buffer from user space if IOR or IORW.  Otherwise, `request` will
+        // just be an empty buffer.
+        if (_IOC_DIR(cmd) & uapi::_IOC_WRITE) != 0 {
+            reader.read_all(&mut request, GFP_KERNEL)?;
+        }
+
+        // Grab the GPU if we can, and call a GSP API.
+        let reply = data.gate.with_gpu(|api| {
+            dev_dbg!(
+                data.dev,
+                "ioctl {cmd:#x} on {}, {} bytes in\n",
+                api.spec(),
+                request.len()
+            );
+
+            #[expect(clippy::match_single_binding)]
+            match cmd {
+                // TODO: Add a method to NovaCoreApi to make standard
+                // GMCAPI calls.  For example:
+                //
+                //     NOVA_CORE_IOCTL_FOO => {
+                //         let reply = api.cmdq().send_gmc_command(
+                //             Foo::new(&request)?,
+                //             |_event| Ok(()),
+                //         )?;
+                //
+                //         reply.into_bytes()
+                //     }
+                //
+                _ => {
+                    // Echo the request back in the meantime.
+                    let mut reply = KVec::new();
+                    reply.extend_from_slice(&request, GFP_KERNEL)?;
+                    Ok(reply)
+                }
+            }
+        })?;
+
+        // If there is a reply, write it back, but only if we're supposed to.
+        if !reply.is_empty() && ((_IOC_DIR(cmd) & uapi::_IOC_READ) != 0) {
+            writer.write_slice(&reply)?;
+        }
+
+        Ok(0)
+    }
+}
+
+/// Registers the misc device for the GPU, using the identifier `index`.
+///
+/// # Safety
+///
+/// The caller must not call `mem::forget()` on the returned
+/// [`MiscDeviceRegistration`] or otherwise prevent its [`Drop`]
+/// from running.  Doing so would prevent misc_deregister() from being
+/// called, and then the kernel would have a pointer to a leaked object.
+pub(crate) unsafe fn register(
+    index: u32,
+    gate: Arc<GpuGate>,
+) -> Result<impl PinInit<MiscDeviceRegistration<NovaCoreMisc>, Error>> {
+    let options = MiscDeviceOptions::new_indexed(c"nova-core", index)?;
+
+    // The initializer for the data shared by every file opened on this node.
+    let data = try_pin_init!(NovaCoreMisc { gate });
+
+    // SAFETY: By this function's safety requirements, the returned
+    // registration is not forgotten.
+    let init = unsafe { MiscDeviceRegistration::register(options, data) };
+
+    Ok(init)
+}
diff --git a/drivers/gpu/nova-core/nova_core.rs b/drivers/gpu/nova-core/nova_core.rs
index 758d9172744f..7d745248ffc2 100644
--- a/drivers/gpu/nova-core/nova_core.rs
+++ b/drivers/gpu/nova-core/nova_core.rs
@@ -21,6 +21,7 @@
 mod gsp;
 mod irq;
 mod mctp;
+mod misc;
 mod mm;
 #[macro_use]
 mod num;
-- 
2.54.0

