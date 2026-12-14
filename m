Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797290735;
	b=fwO2WA2CIh9ssMngKEO6/ur+3ZTetqCL7+ybbevB3RvOzfQF0A/Jqk/R1MIBUmTx4JWI
	 YrU647FmTXjFqpxW437+aK/w7z1gQmUSSATWEstnUbPR05dSJsCMylcWOwRk3xxt6JyAm
	 T6rkPqcAsBZ+rSMzxcrJwnNv5d/NqanH9i5geOO1iU+6TTMe/0qeAkbYjeK8pezd9fYsN
	 jH2H1q4pZ35s+/ITt+ZCbZjUKmU9O2mJs5Dz3qxij/U7qqtk1yYRux8YC5nq0uz9VYF5r
	 QlUuwm8PTh5iON+b375y9WiY6RLIvdJbyEcPsQy/0GTOn0pedmy3GiMHbGdDnW8a9Kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290735;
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
	bh=RLbl1oCqFm2m2TeTxbe0gNql3gCXBcXRbeqI9xKpnq8=;
	b=MRskYFy2kSNBh/ZHsYRuxUev2bKPT4PkCJtpA4tXCfIxU5G1IQpvoQvzgIexjAQ//rvU
	 l/wD61+lrn6eCsTiBMoR3ANm5eKGnfh/mXr1/CDn+TYCqMliuLX87g9CQU8NHnVRQQIo3
	 h0YhmJ5NB8ufYGEJHVQGOMjjf+zSXxjLAjC2gL3CW6w5mtHOCq1Lcn6KQLW1jbDoe3f39
	 pR/fvnH2kFnNZKTh+dUH7q8gxHS6S5zX/Pgq9jLhceoUM4jjpoBHcNch4j4446HIpr+zX
	 IIpxT/mmGhvIyRI/8HPxuflpHipRvrUlVh8DfzL1GITksMWtWuDwHJOeaN5rjQKGqpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=e6NGwbgN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.44
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010044.outbound.protection.outlook.com [52.101.201.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D04606A32E
	for <nova-gpu@lists.linux.dev>; Mon, 14 Dec 2026 23:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79D04606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=e6NGwbgN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DxN44IO0bRkzW+SnBrTTIMDVTxVshoVXP/leAo5VfRIfw61XrpcKts13D9PsX4IIjbEUjYSaSknmOoVpv+Uxk+zwrHJzjMGD8HuWRQmTt8tiluQrYaieehCEUdl1L1N5+ItW2UfTrq5P9A+Gd0F75ZrsqRxViwNAfBseJx3BPjl+K/R3pidYb44mZN6ZPHK4rYF5jKNla91mRMuhVWKP3JD4Yd1lLgAneADgciP4OcypH94f9aLKvB3iyvBb+pa5UCJGPWMSqa2+TZVjewsbI7+a/R0DJRfHrrwyr6twdf+wyIkGf8cYFI85olwlT+BE9y+MFQSRn33ZeFSbWorQEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RLbl1oCqFm2m2TeTxbe0gNql3gCXBcXRbeqI9xKpnq8=;
 b=FSM4ODp5sctvJQZa5IVvy7Uhjvf2BJJJWVVuZuM0T2vJtOudl/5vpJU5EbArD/Re7K6dPvRQN2uHYe1SCpTKpXvZgPf2w9CQDbl9y1w2UShm+ehWTjk7EzorbTBco26FsWLA0Ll5R/R1nB8GR+Dcisd7vPNglAke0EemrE3ab7N3w6w8N7GUgzMVOBN9bxAlcH3amz54jN54i27CYXGCIrrhZ4FayEgRvfA0+3Kzt/BV4stXV1sR0bCsD5UpI0gFcw+P4oevM0MlkzPmFqcduvpFuYTSc1ez3SCFqaEZuHJ1CkmW3jhQSK+ch6VH/MzW9jlZ31GedRIKGKUlT9rr3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RLbl1oCqFm2m2TeTxbe0gNql3gCXBcXRbeqI9xKpnq8=;
 b=e6NGwbgNpV+fV3SO8bm2F0Er7rmP7cfSX8+QZMPcjG8i3YhKFqZY3YcXeVaZnkTWk6GYZnQkVN9PZjN81ZKPEgMt9NEv4ln0NdBIfQN43xFoSwoZV60eTBbcULxw1NkRGSM9zn+B4X3Fzqf7hiktoMb+rN+1xeZmwh/+28vQTwKnlec+nYFecybyl4QxGz3Z5MiqETMNPmWJsvzV4ejnQTZtfc3KaXbVYbmLbjqihCVqWx6epGmhPgtsfDr9YAd2ee2JUwvdScU2F21zWcuInESEeAs3/4vJD9gSKcZf4ECl5MBULQc3Pum7uh79e81d4bPKc1rHdeRT2swHO5tllQ==
Received: from PH8PR05CA0007.namprd05.prod.outlook.com (2603:10b6:510:2cc::18)
 by SA1PR12MB7365.namprd12.prod.outlook.com (2603:10b6:806:2ba::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 23:25:22 +0000
Received: from MW3PEPF00001653.namprd21.prod.outlook.com
 (2603:10b6:510:2cc:cafe::37) by PH8PR05CA0007.outlook.office365.com
 (2603:10b6:510:2cc::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.2 via Frontend Transport; Mon, 14
 Dec 2026 23:25:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 MW3PEPF00001653.mail.protection.outlook.com (10.167.249.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Mon, 14 Dec 2026 23:25:22 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 15:24:58 -0800
Received: from ttabi.nvidia.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 15:24:57 -0800
From: Timur Tabi <ttabi@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alexandre Courbot
	<acourbot@nvidia.com>, <jhubbard@nvidia.com>, <ecourtney@nvidia.com>,
	<nova-gpu@lists.linux.dev>
Subject: [RFC PATCH 3/4] gpu: nova-core: add a revocable gate for the GPU API
Date: Mon, 14 Dec 2026 17:23:59 -0600
Message-ID: <20261214232400.2459837-4-ttabi@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: MW3PEPF00001653:EE_|SA1PR12MB7365:EE_
X-MS-Office365-Filtering-Correlation-Id: a66ad422-3341-44c0-3b3e-08df5a398637
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|376014|23010399003|1800799024|56012099006|11063799006|6133799003|3023799007|22082099003|18002099003|261009223027099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261021123027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	W8Y1egEV0csiSgkPmhvIPqlmC8F36J6pleypqmx7xjLOizx6TRNSwoNeyMAjMjQ0Naw1Q6Nvy+UIPjGW/z7iT3ySBcZZxjr7cwnquPlkz/Lro8/3QCSFScWcIB7k4pswjCosHHTSDG1x4V8NYMaGOAwpwyxgodkuMzXsTHNjTtDkzUVh1w8mV88ihB4XWl/uiGtDx2hxaG+Jv4QG0p6GAdo6Utl53vmCottjh6OUHuXI4HKZcfIrkflGR4uFkFzCts4rBqF2GwG/olgHdoXnUCRuZRg3j6UyRk8vnhRGOjU2ikENE81+ZxDpzqYr3DN6Ap9Ag+xSyuVf/fUrTKy/vrgT4xK+LnGQcAnWkD7vr/2VAnxgTjE55TisgP2ONOg/nksECl3fTytC2095JCJi/NIijN0KLtkAHgQSbUwOq7Ja1iC2rwEnu4RAjWd1qgptqk1yYynmOFMgtVjI7llIBtViZrX45pffrun2sO0VpyfMtwj60xDf4UKQeGNAqgATm3YMlZ3ht+d8pQH+40Y51Vc2ebpSWYDSRkHmtpM+p+NCeob0ntDMfB3ENtPiJYbYMyg5zP+K1bj5l50IqqQkCSgMC8dUW0JfPtKhbzOLwhHwP8jTl9tkQCiot5AaX+CJ7/g7YQ9ec8r+S6dQUhpXI+rMeAzj7I6HyMftEXdE3is=
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(376014)(23010399003)(1800799024)(56012099006)(11063799006)(6133799003)(3023799007)(22082099003)(18002099003)(261009223027099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261021123027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	XMnvX8MOctugMT8NwPcXBA9OQyVV5QBHqG/jovmy9hUFonGp1eO4kPHH5yv57ciooeta8kmL2Oa3vNZgf7ohyIPZmCDie0aAJl5pgrpjqSbOSfiw63y6hUjFh+W5L5sE+6UggRgq4dCQdYsu2ET2HcOt0HTNOubvjeBCQcDZduw6zUvykzkC+pyyCjJ8zJeruNVhzZzgxZ8TKaYgVjWGagPHMI7+2NK6ZOf2PwsI2sNaj+5cMZJZP/vPFcr/mxvTY04i/YlT+UoY86Obpg6LrDe4x3DOlv0duRyHe/aRCUuqdI0bJ3+rtu5YeyLz6BlocTgcHl07ZUIfal2x5IMK96aYE34pMu48RgG9L6LecCyWEnteGO3BW8yF4dy8GrFqCO9QetrZDuz9WkzP0qhCSFMgQnkaRFbRzWp76PFqHejqC1LZ9/ULveH0OMCn3UvT
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 23:25:22.0244
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a66ad422-3341-44c0-3b3e-08df5a398637
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW3PEPF00001653.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7365

Add a "gpu gate" that allows character devices to access the GPU
(specifically, the NovaCoreApi interface) while it's still there.
An open file descriptor does not automatically close if the GPU
behind it unbinds, so each character device call (e.g. read, write,
ioctl) needs to verify access first.

GpuGate hands the NovaCoreApi out only while the GPU is still there.
NovaCoreApi provides both GSP-RM commands and PCI device access.
Users run inside an SRCU read-side critical section.  Since GSP-RM
waits for a reply, users can also sleep.

Revocation clears a flag and then waits for the users that are already
running, similar to how drm_dev_enter() and drm_dev_unplug() work.

GpuGateOwner is the write side: dropping it revokes the gate and waits.
It is declared before the fields it points at, so revocation completes
before the GPU is torn down.

Signed-off-by: Timur Tabi <ttabi@nvidia.com>
---
 drivers/gpu/nova-core/driver.rs    |  13 ++-
 drivers/gpu/nova-core/gate.rs      | 138 +++++++++++++++++++++++++++++
 drivers/gpu/nova-core/nova_core.rs |   1 +
 3 files changed, 151 insertions(+), 1 deletion(-)
 create mode 100644 drivers/gpu/nova-core/gate.rs

diff --git a/drivers/gpu/nova-core/driver.rs b/drivers/gpu/nova-core/driver.rs
index 8f7914d9269f..874a98acf83d 100644
--- a/drivers/gpu/nova-core/driver.rs
+++ b/drivers/gpu/nova-core/driver.rs
@@ -24,6 +24,7 @@
 
 use crate::{
     api::NovaCoreApi,
+    gate::GpuGateOwner,
     gpu::Gpu, //
 };
 
@@ -32,9 +33,12 @@
 
 #[pin_data]
 pub(crate) struct NovaCore<'bound> {
+    // Fields are dropped in declaration order: the gate is revoked, which waits
+    // for the users that are still running, and only then is the GPU torn down.
+    gate: GpuGateOwner,
     #[allow(clippy::type_complexity)]
     _reg: auxiliary::Registration<'bound, ForLt!(NovaCoreApi<'_>)>,
-    /// The handle registered above, kept here so that it has a stable address.
+    /// The handle `gate` points at, kept here so that it has a stable address.
     api: NovaCoreApi<'bound>,
     #[pin]
     pub(crate) gpu: Gpu<'bound>,
@@ -176,6 +180,13 @@ fn probe<'bound>(
                     )?
                 }
             },
+
+            gate: {
+                // SAFETY: `api` is initialized above and lives at a pinned stable
+                // address. `gate` is declared before `api` and `gpu`, so it is dropped,
+                // and hence revoked, before anything it points at goes away.
+                unsafe { GpuGateOwner::new(&*core::ptr::from_ref(api)) }?
+            },
         })
     }
 }
diff --git a/drivers/gpu/nova-core/gate.rs b/drivers/gpu/nova-core/gate.rs
new file mode 100644
index 000000000000..4b8bf79b330e
--- /dev/null
+++ b/drivers/gpu/nova-core/gate.rs
@@ -0,0 +1,138 @@
+// SPDX-License-Identifier: GPL-2.0
+
+//! Revocable access to the GPU for users that outlive device unbind.
+//!
+//! A file descriptor on a nova-core character device stays usable after its PCI
+//! device is unbound, so it holds an [`Arc<GpuGate>`] rather than a borrow of
+//! the GPU.
+//!
+//! This is similar to `drm_dev_enter()` and `drm_dev_unplug()` in Rust: users
+//! run inside an SRCU read-side critical section, in which they may sleep,
+//! because GSP-RM commands wait for a reply.  Revocation waits for the command
+//! to finish before teardown.
+
+use kernel::{
+    new_srcu,
+    prelude::*,
+    sync::{
+        atomic::{
+            Acquire,
+            AtomicFlag,
+            Release, //
+        },
+        Arc,
+        Srcu, //
+    },
+};
+
+use crate::api::NovaCoreApi;
+
+/// Revocable access to the [`NovaCoreApi`] of one GPU.
+#[pin_data]
+pub(crate) struct GpuGate {
+    #[pin]
+    srcu: Srcu,
+    /// Whether `api` may still be dereferenced.
+    alive: AtomicFlag,
+    /// The API of the GPU this gate guards.
+    ///
+    /// `'static` is a placeholder. The pointer really stops being valid when
+    /// the device unbinds, which no Rust lifetime can describe. Giving this
+    /// struct an actual lifetime parameter would spread it to the open files,
+    /// and `MiscDevice::File` requires `'static`.
+    ///
+    /// `alive` says whether the pointer may still be used, and `with_gpu`
+    /// lends it out for a single call so that the placeholder lifetime
+    /// cannot escape.
+    api: *const NovaCoreApi<'static>,
+}
+
+// SAFETY: `api` is only ever turned into a shared reference, `NovaCoreApi` is
+// `Sync`, and the other fields are `Sync` too, so a `GpuGate` may be used from
+// any thread.
+unsafe impl Send for GpuGate {}
+// SAFETY: As above.
+unsafe impl Sync for GpuGate {}
+
+impl GpuGate {
+    /// Runs `f` against the GPU and returns the reply payload it produced, or
+    /// fails with `ENODEV` if the GPU is already gone.
+    ///
+    /// `f` may sleep: it runs inside an SRCU read-side critical section, and
+    /// revocation waits for it to finish. Keep it to GPU work and copy to and
+    /// from userspace in the caller instead: a faulting copy in here would
+    /// stall device unbind for as long as the fault takes.
+    // The character device added by the next patch is the first caller.
+    #[expect(dead_code)]
+    pub(crate) fn with_gpu(
+        &self,
+        f: impl FnOnce(&NovaCoreApi<'_>) -> Result<KVec<u8>>,
+    ) -> Result<KVec<u8>> {
+        let _guard = self.srcu.read_lock();
+
+        // Check if the GPU is still accessible.
+        if !self.alive.load(Acquire) {
+            return Err(ENODEV);
+        }
+
+        // SAFETY: `alive` was observed set from inside the SRCU read-side
+        // section, and `revoke()` clears it before waiting for a grace period,
+        // so the pointee stays valid until `_guard` is dropped. The elided
+        // lifetime in `f`'s argument is higher-ranked, so `f` cannot observe
+        // the erased `'static` or let the reference escape.
+        f(unsafe { &*self.api })
+    }
+
+    /// Revokes access and waits for the users that are still running.
+    ///
+    /// Once this returns, [`GpuGate::with_gpu`] fails and nobody is inside it
+    /// anymore, so the GPU may be torn down.
+    fn revoke(&self) {
+        // Stop future callers from reaching the GPU.
+        self.alive.store(false, Release);
+
+        // Wait for the callers already inside `with_gpu` to leave.
+        self.srcu.synchronize();
+    }
+}
+
+/// Owner of a [`GpuGate`], revoking it when dropped.
+pub(crate) struct GpuGateOwner(Arc<GpuGate>);
+
+impl GpuGateOwner {
+    /// Creates a gate for `api`.
+    ///
+    /// # Safety
+    ///
+    /// The returned owner must be dropped before `api`, or anything reachable
+    /// through it, becomes invalid.
+    pub(crate) unsafe fn new(api: &NovaCoreApi<'_>) -> Result<Self> {
+        // Give up the borrow, then put the placeholder lifetime in its place.
+        let api: *const NovaCoreApi<'_> = api;
+        let api: *const NovaCoreApi<'static> = api.cast();
+
+        let init = try_pin_init!(GpuGate {
+            srcu <- new_srcu!("nova-core-gate"),
+            alive: AtomicFlag::new(true),
+            api,
+        });
+
+        let gate = Arc::pin_init(init, GFP_KERNEL)?;
+
+        Ok(Self(gate))
+    }
+
+    /// Returns a handle that may be kept alive independently of the GPU.
+    // The character device added by the next patch is the first caller.
+    #[expect(dead_code)]
+    pub(crate) fn handle(&self) -> Arc<GpuGate> {
+        self.0.clone()
+    }
+}
+
+// Should be called (automatically) when the GPU device is unbound.
+impl Drop for GpuGateOwner {
+    fn drop(&mut self) {
+        self.0.revoke();
+    }
+}
diff --git a/drivers/gpu/nova-core/nova_core.rs b/drivers/gpu/nova-core/nova_core.rs
index a8f6dc22057b..758d9172744f 100644
--- a/drivers/gpu/nova-core/nova_core.rs
+++ b/drivers/gpu/nova-core/nova_core.rs
@@ -16,6 +16,7 @@
 mod fb;
 mod firmware;
 mod fsp;
+mod gate;
 mod gpu;
 mod gsp;
 mod irq;
-- 
2.54.0

