Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797290722;
	b=DamLaUnc8qOYKgHnvZiLa3D4/zE5AEzEwrk+NNY3geuf1fHAWn0hCquPow4CBrJ+zaGQ
	 e0rZlRHZIN1o4dySea6cTmh81u+DlTbUFUA1xwlpDHgpiagrvq+XAXqEPekwp8coaHunw
	 L9YNBTQWXpqrnkGVbixUPFMt+R77ppRVT4vFMDnpXAaOU3m0qbmQr8bH3R3DEaFkIVxXG
	 Ys7Y1/L/+H0abfIVpn+S3vG6ngYBtZZgjCCxjkZ6tMLm8EGBuRfYnziml2KyFMoqrQrb0
	 xplUS5AZBaLFyCYTIgwHf7cE9KMl2CqIaUv4tNtM65n9Gj3rgKVEg5kjh/ngB4Zyimw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290722;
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
	bh=1BR3HUuBJLludj+fKwqAI12aD7s9Rd+z05wEiiHG14Y=;
	b=LpkZGBKahr0FWRfO8JtpbC/D3N9e6MeO3yRu1Y7NyhE7ML4yx8zGfF+j0fhDAi621dtj
	 xEszckWLS9B9DIqoCQ44IdyVmFemoLlMAHQQUPmrTnRb7+HySH7G3clqIA5h+CdESGe8z
	 SrkMiDRBV/kpdwNS7bCCTcuV8mo66qEBvi8q72eYc3/jAyF5JGZ4dGh0SupJ+1b9xF2fC
	 UQWqTCx9ihFfoV3dMqxnpYSfXrGKD8Vpr9PTpViokYgKsOyXr8rHf+D3F78y3BBseNCTD
	 GY6JrIxkeHHjCn3A1r+n8wWnpjAsmswg0OVC6DgVZ5eTJDSzOSNDJ7nO7zNepAgAtRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NhiAvvKx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.21
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012021.outbound.protection.outlook.com [52.101.43.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0132606A31D
	for <nova-gpu@lists.linux.dev>; Mon, 14 Dec 2026 23:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0132606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NhiAvvKx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qUy8aYT0IXYRpWUYjUZGR9/V8IMDW5lXKlokwOZmePahecy5yt7NdCa07dnKbvn41YVVmA3J3mS5zej7xNI/b0VNzPhx1FlpbCt/KYOF19Ty+kTx7iAifM18eBJCjRior7Rmuaabj3gImC5RUFHjTl9bsjxtS2BnOvALYlCqjmYs90+2Z9XadAIpdw0wUA3W95ESwW/cKXMvEy1RDaD2MVXA5jUY/+3RzJABy/QyVtD8AfNU7wEDL0xfL4epG41pkLwpzOz/rl4jgONaN8haq1uPWaiCcT6bc4jeHBV1O7+dkrXDIcZnN4eqd99xo7u8x7i9Yd6X32vCqdlGAY8oKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1BR3HUuBJLludj+fKwqAI12aD7s9Rd+z05wEiiHG14Y=;
 b=GqOjR6JqCVQm1T2fSU2OORgptJ3qPCTSljOeV44b7IqVQxwECbbmXSY4qsnwtkyV1aF0TEWpJQ4BHb0L0WVQja3xkEjhoMEnLALuTLXnYsTCyEZz/XrMqCKDLvM/pApOs2TiGAzWa7lbXO+ObjJR0YGRVcQZ1ZBNGB93+w0xWb+lFEwSMMMKQ7CGkvXQtFfg8ZFlMD+VEERkUbL/dEjY1Q3EBhEp4uF0TNRutnwiEdMg9f3jXDSxflB0g7NviZgT69Ci0iLspI27N01ao+f45SrRO/btqJFt7dB9ZbIMoXZwRNTo6UUOph/CnOOPZzWLRss5cBk+AcR5VEZ9YyKMBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1BR3HUuBJLludj+fKwqAI12aD7s9Rd+z05wEiiHG14Y=;
 b=NhiAvvKxjXtNPObZdhp/GP7GaJLZxIZWHzaN/dbOHAZFFsk/1vYvOkw4q+rmftX17wGd1vuMyskFMOz3OTafrzxs/VKWPX1MnsQMxfGBxd7u3ilW00ThrQbhCsKj/E662/bq0W6MI12ceriecNV0sbH17mcWWQds1YrvOnzT2F8I+Q99qkvt1bZalvadSV0nIhg9Elj4FbZCZHaaOqespD0X9MeqqBvSyQnIHfzGwLtBwve7thM7DtT3XJgjB/y7dV99eIuTXOanshKkni4j9/XQ/5X/6AG0dyNokyKTVulppbhDgRR5kL2Q5hYFIZRQx7EUAKUJK33OMniPJ2H9Kw==
Received: from CH3P220CA0009.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:1e8::27)
 by CH8PR12MB9792.namprd12.prod.outlook.com (2603:10b6:610:2b5::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Mon, 14 Dec
 2026 23:25:16 +0000
Received: from CH2PEPF00016D47.namprd02.prod.outlook.com
 (2603:10b6:610:1e8:cafe::a4) by CH3P220CA0009.outlook.office365.com
 (2603:10b6:610:1e8::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 23:25:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CH2PEPF00016D47.mail.protection.outlook.com (10.167.244.116) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 23:25:16 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 15:24:57 -0800
Received: from ttabi.nvidia.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 15:24:56 -0800
From: Timur Tabi <ttabi@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alexandre Courbot
	<acourbot@nvidia.com>, <jhubbard@nvidia.com>, <ecourtney@nvidia.com>,
	<nova-gpu@lists.linux.dev>
Subject: [RFC PATCH 1/4] rust: miscdevice: add support for indexed device names
Date: Mon, 14 Dec 2026 17:23:57 -0600
Message-ID: <20261214232400.2459837-2-ttabi@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D47:EE_|CH8PR12MB9792:EE_
X-MS-Office365-Filtering-Correlation-Id: e3964a44-8dcb-4a6f-c592-08df5a3982cc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|22082099003|18002099003|10067099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	97XXG9SQa5gPHUcyCrXHST+oSpRxG5nYfN3lOXErt//K2NWSrdAHHDiXKdJoefSmofReMwr01TpiGdlvQUjM1LrNFh4GceexEYU6YuU9NJgleBY86pVm6ostJpdIuZu1iuAuhhhXLAvSwisDX3XdRg2QKuvb1SJIaNYO3gGi0QqEfat1EsV4Q54nODp7ENGvGnulq1vM3YSh9SvPXur8Mn0aZqtfdKTHbV32AtynkMPiLp9XqBfwKOYB6e8mydbU2rHL9DHZ9+hPqikwvI+uQDCjfk1l66a8NwFNER0OOI01wV8/7bzqZJRZ03sqtsNSa4eaDwdjo7myZS2gdtl+oHKV/S0TiHXvdcwX2BeE3tKGruGATEgqnu59gI6Vy8Q6KeJ07Ps7HtDhKIKRUoLzZ/QPs/O6qwSgAh8k2pRa/0ZjD/9xROeBHpIKul05jzrkD4f2JCgLtB1TeGI1Cj8idaMWHllkWAUebieIrk5R6qzyg1qkc6YTODPFWeWPzhPmryTI/bZt1u0gsmiJxgNDMqpjwUBbNGI85pDeY2vdXj46xOyTLeVdkupAN4EOyVXTMAgMkMhU7LrfSMUL2rog5TErhnTDjbTeosFTv7Co2V/oo81BJSpKqa1lzIdQ5T162hgPvhg3YxJPYgJrMvC1PM/SjhrV3+f3sHWxZoneXzqYQNA2QzpvMtaP12FPdXzRNCSFIkr0pztZKot3uS+POA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3F/e1oetn7VI5akGqXNhJSNItGLBCKpHX9+6MtIDRpQxdK7QS4/BJH4QKUFY7mgpw3QgSLhgmW0lpPbMF5IS9wBXUNpAvcOIPJIXvIa4kZzZFsObhQsIYNy30V/L835Ea1GH8RknW1K23MWAHqu7ta2bg5sznqYmh/B8sQCv22wPg5083krQCzoOWipILLG07Nna6VYAjEL/oGtejcHfe8hZXVnYVjerzT4D4ULUKMc8ejMXNk/QITWsFt31+aLH7nK1CH+MSc4+4UylXDpXEbbCli2sXbsWV1H9PsrqS76LkDP7TftjR4fpRhG+1VGmjTSjKGDQoRQILZIHOrkJg69+bYa4CHDgwXf1iISIo4vT43LM3+5OpNRI3VkKwzaPKgRJY1u527iQ2oNlXqHvM82K+89mIxWs4lVZYBbAnoFE3zGCR6M+sOav16U1TNor
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 23:25:16.2474
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e3964a44-8dcb-4a6f-c592-08df5a3982cc
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D47.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB9792

Add a constructor to MiscDeviceOptions for creating a device name
that consists of a simple string followed by a number.  This
is useful for drivers that need to create a separate misc /dev
entry for each supported device.  Also update the miscdevice
sample accordingly.

In order to allow MiscDeviceOptions to handle a runtime-generated
device name, the `name` field changes from public &'static CStr
to a private owned CString.  Creating a new misc device now requires
calling either new() for a fixed string, or new_indexed() for a
string with an integer appended.

A few side effects of this change:

1) Because `name` is now an owned CString, MiscDeviceOptions can
no longer derive Copy or Clone.

2) MiscDeviceOptions::into_raw() is replaced with to_raw() and now takes
Self by reference.  Clippy requires into_ functions to take Self by
value, hence the rename.  Without Copy, taking Self by value becomes a
move, and MiscDeviceRegistration::register() cannot move `opts`
out of MiscDeviceRegistration.  This is also why to_raw() is now private.

3) MiscDeviceRegistration now owns the MiscDeviceOptions struct that was
used to create the MiscDeviceRegistration object, because the misc core
keeps dereferencing `name` until deregister.  Currently, that's the only
field in MiscDeviceOptions, but more fields could be added as miscdevice
support expands.

4) Registration can now fail because the MiscDeviceOptions constructors
can fail.

Signed-off-by: Timur Tabi <ttabi@nvidia.com>
---
 rust/kernel/miscdevice.rs        | 50 +++++++++++++++++++++++++-------
 samples/rust/rust_misc_device.rs | 16 +++++-----
 2 files changed, 48 insertions(+), 18 deletions(-)

diff --git a/rust/kernel/miscdevice.rs b/rust/kernel/miscdevice.rs
index 900676ea6bbc..b05969f9938b 100644
--- a/rust/kernel/miscdevice.rs
+++ b/rust/kernel/miscdevice.rs
@@ -25,6 +25,7 @@
     module::this_module,
     prelude::*,
     seq_file::SeqFile,
+    str::CString,
     types::{
         ForeignOwnable,
         Opaque, //
@@ -36,18 +37,38 @@
 };
 
 /// Options for creating a misc device.
-#[derive(Copy, Clone)]
 pub struct MiscDeviceOptions {
-    /// The name of the miscdevice.
-    pub name: &'static CStr,
+    /// The name of the device node in `/dev`.
+    name: CString,
 }
 
 impl MiscDeviceOptions {
+    /// Create a misc device whose device node is called `name`.
+    pub fn new(name: &CStr) -> Result<Self> {
+        Ok(Self {
+            name: name.to_cstring()?,
+        })
+    }
+
+    /// Create a misc device whose device node is called `name` with
+    /// `index` appended to it.
+    ///
+    /// This is for drivers that give every device they probe a device node of
+    /// its own.
+    pub fn new_indexed(name: &CStr, index: u32) -> Result<Self> {
+        Ok(Self {
+            name: CString::try_from_fmt(fmt!("{name}{index}"))?,
+        })
+    }
+
     /// Create a raw `struct miscdev` ready for registration.
-    pub const fn into_raw<T: MiscDevice>(self) -> bindings::miscdevice {
+    ///
+    /// The result holds pointers into `self`, so `self` must stay alive until
+    /// the registration it is used for has been deregistered.
+    fn to_raw<T: MiscDevice>(&self) -> bindings::miscdevice {
         let mut result: bindings::miscdevice = pin_init::zeroed();
         result.minor = bindings::MISC_DYNAMIC_MINOR as ffi::c_int;
-        result.name = crate::str::as_char_ptr_in_const_context(self.name);
+        result.name = self.name.as_char_ptr();
         result.fops = MiscdeviceVTable::<T>::build();
         result
     }
@@ -63,7 +84,7 @@ pub const fn into_raw<T: MiscDevice>(self) -> bindings::miscdevice {
 ///   [`MiscDeviceRegistration`] instance.
 /// - Deregistration occurs exactly once in [`Drop`] via `misc_deregister()`.
 /// - `inner` wraps a valid, pinned `miscdevice` created using
-///   [`MiscDeviceOptions::into_raw`].
+///   `MiscDeviceOptions::to_raw`.
 #[repr(C)]
 #[pin_data(PinnedDrop)]
 pub struct MiscDeviceRegistration<T> {
@@ -71,6 +92,13 @@ pub struct MiscDeviceRegistration<T> {
     inner: Opaque<bindings::miscdevice>,
     #[pin]
     data: T,
+    /// The options `inner` was built from.
+    ///
+    /// The raw `miscdevice` holds pointers into these options, and the misc core
+    /// may dereference them until `misc_deregister()` returns. That call happens
+    /// in [`PinnedDrop::drop`], which runs before any field of this struct is
+    /// dropped.
+    opts: MiscDeviceOptions,
 }
 
 // SAFETY: It is allowed to call `misc_deregister` on a different thread from where you called
@@ -96,16 +124,18 @@ pub unsafe fn register<'a>(
     {
         try_pin_init!(Self {
             data <- data,
-            inner <- Opaque::try_ffi_init(move |slot: *mut bindings::miscdevice| {
+            opts,
+            inner <- Opaque::try_ffi_init(|slot: *mut bindings::miscdevice| {
                 // SAFETY: The initializer can write to the provided `slot`.
-                unsafe { slot.write(opts.into_raw::<T>()) };
+                unsafe { slot.write(opts.to_raw::<T>()) };
 
                 // SAFETY: We just wrote the misc device options to the slot. The miscdevice will
                 // get unregistered before `slot` is deallocated because the memory is pinned and
                 // the caller guarantees that the destructor of this type will run.
                 //
-                // The `data` field is already initialized and is only dropped after
-                // `misc_deregister` in `PinnedDrop::drop`. Since `T: Sync` and the caller
+                // The `data` and `opts` fields are already initialized and are only dropped after
+                // `misc_deregister` in `PinnedDrop::drop`, so the device name borrowed by `slot`
+                // stays valid for as long as the misc core uses it. Since `T: Sync` and the caller
                 // guarantees that `Drop` will run before `T` becomes invalid, it is sound for the
                 // `open` callback to access `&MiscDeviceRegistration<T>` until `misc_deregister`
                 // returns.
diff --git a/samples/rust/rust_misc_device.rs b/samples/rust/rust_misc_device.rs
index f5b2b00b933a..c1fa55d5db95 100644
--- a/samples/rust/rust_misc_device.rs
+++ b/samples/rust/rust_misc_device.rs
@@ -151,15 +151,15 @@ impl kernel::InPlaceModule for RustMiscDeviceModule {
     fn init(_module: &'static ThisModule) -> impl PinInit<Self, Error> {
         pr_info!("Initialising Rust Misc Device Sample\n");
 
-        let options = MiscDeviceOptions {
-            name: c"rust-misc-device",
-        };
-
         try_pin_init!(Self {
-            // SAFETY: `_miscdev` is stored in `RustMiscDeviceModule` and dropped when the module
-            // is unloaded; `mem::forget()` is never called on it.
-            _miscdev <- unsafe {
-                MiscDeviceRegistration::register(options, try_pin_init!(RustMiscDevice {}))
+            _miscdev <- {
+                let options = MiscDeviceOptions::new(c"rust-misc-device")?;
+
+                // SAFETY: `_miscdev` is stored in `RustMiscDeviceModule` and dropped when the
+                // module is unloaded; `mem::forget()` is never called on it.
+                unsafe {
+                    MiscDeviceRegistration::register(options, try_pin_init!(RustMiscDevice {}))
+                }
             },
         })
     }
-- 
2.54.0

