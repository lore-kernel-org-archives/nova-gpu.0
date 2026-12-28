Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798456162;
	b=nvfbzdF7qMV+LITTPn/88DWRQ4M47ORyxB4mp9Ei8gG5OEkXhBjXFLH6zF6N7ZeCG+xg
	 HuwAIiStRHY1/fjWwG/7Y/klVpNxH51QIl4AxIfd/GCUPw/HYm0VO4XtcMYC5efauKHpb
	 An0g4a6uQmp2Hzlz0bvnM7EcllrIDCqHGudHZ3C7RcdVc514U31aip5m8qQzmS5hNewpj
	 MP3vc1RnmJkwhaOHYgq48eLl/DmXQ5bXQU7jIeowsJCwd6kR28RVyAjEQC65SRDNva7Ue
	 9ieMppgKVCVm+3wH7z/YRzv9PgsM7KbvnOLtlXTZ4dZtf76SINFhxYrxA9WXCRrtIOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456162;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-NV-OnPremToCloud:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=29F6chSyAiwoDplexsGsSroe96yvnOVzY2G0As9v7G8=;
	b=i2S/mSvVCOLSkoKpNXwAH50zDnDJr/t9WWrthUoW4NCkR3COEHANoB2Mo40ZyYvX8rzx
	 U6GnKYH+gCEu6jzuss2ITkbJ8iHkmTIRNl3dQ2JGXL4o21U4ag9huflLeD3FJmHGjuaRC
	 0p17haVvrUyYn53gjV6UluIxaz4KwzTX7zveG5iDBoPBof+xbs5T6Ih8MfosbQhaulkZ2
	 zxhAC4kQUTy1y6zzdvRy/8yDzGGhL4DDH5JQ1l+z2cR8vc0ivdgpz4ztFvy3jnP8Pfs+g
	 Fm+e1PL42m3KRUsdc1yYX67CXPrPpP/FToXLztd7/5YC+A4tCghZZM2aArCZ1fRSXDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LZjTkLef;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.6
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010006.outbound.protection.outlook.com [52.101.56.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67E3D606A6A1
	for <nova-gpu@lists.linux.dev>; Mon, 28 Dec 2026 11:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67E3D606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LZjTkLef
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lzoQnTxirJcmOFycbQzodob7c4HjtdVm4aZOLcPoz3ks4VH+Qo3jNUL7g0VJs18o7OTDcJNjjy/EhMXfH6lDN1v+LfBhlYZ4gIDBGzaex4Sj1HpZwAO6G+1OyBq6AJ3vBbHBnOhwYEks6A09ADDriBIRL/2qkOwaHBN6MbW34yiGwQ0te7uQ+ka4gZulbH8x3tu1RAcbP160Jh8aPnF/YJwfGaw9w58/3TulPNMgVJxnEvMCazyfWKxPwPAPNylGYLIjY/e24/C8PD/EwxK2YkJunsLD5ba2rnTmWlrmNUgjGsXYrfLbypW0ooCpsxxc9avvVEVrQhTxNB/FidrF4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=29F6chSyAiwoDplexsGsSroe96yvnOVzY2G0As9v7G8=;
 b=Q3uvrjCzlAJKTCxmP8gZAAkbto4Y8pQ9TT/xprw2zssSikrFBnXe1HXZuaRXAMdnMfuNnnYoTpDzjs4lEuDjoF1XFcDb1t9NvemzBItrk9jbAYbJmtMDXeGwEDcNRrC6Ew/7ul4mP+UP808dWsOOoJ9lo6+bYcgrHDkEJ18mVF9/lzzl1hMvSkOTxnn1cLWYaVXq67x85jWwQnTYxAs1iLdXihXnksthRNEEdGbeNqUKjJtA4ac4TByziVa+vd2qQyfVgjsqAEuz3wQ9gC2zGwi43EStTYgPZcoZE22JvurVhFti9q6oiWHhSf5Nru/RZjLd4+GfzX+vtLal5HUZ9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=29F6chSyAiwoDplexsGsSroe96yvnOVzY2G0As9v7G8=;
 b=LZjTkLef+X9HmCy926aM1Wu7vkhV8kUXSqLZY3Wb1C7WT6+8oAX3pfyg5gy0Z525NvnnI22nA2yHuTQMBMM0rto6Ad5/+VBiHpdgb4XYL4l+xJmX73R/noeePUg517Kb0Yn5/4HM125uYN9hkPfvB058GPt9MP/mXbmqEkjGigkUObBvb7KX6sb+jdctP0WqzoxUSPSPcPcn7zS/Z5GZaWHxPtPlNMQaYxIash7f+SulX9ULHPeJvzNtKsyzWUwxuXxdWdDi7mPWQxE6UFcQ/qy1YEb6rp/1u6KGNNbklrWhZptM58morprOku8NpK6DLwFy8zAH50GNj6FyLTyN9A==
Received: from BL1PR13CA0119.namprd13.prod.outlook.com (2603:10b6:208:2b9::34)
 by SJ0PR12MB8092.namprd12.prod.outlook.com (2603:10b6:a03:4ee::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 11:09:13 +0000
Received: from BN7PEPF000000A0.namprd04.prod.outlook.com
 (2603:10b6:208:2b9:cafe::37) by BL1PR13CA0119.outlook.office365.com
 (2603:10b6:208:2b9::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend Transport; Mon, 28
 Dec 2026 11:09:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BN7PEPF000000A0.mail.protection.outlook.com (10.167.248.152) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 11:09:11 +0000
Received: from rnnvmail204.nvidia.com (10.129.68.6) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 03:09:00 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail204.nvidia.com
 (10.129.68.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 03:08:59 -0800
Received: from inno-dell.home (10.127.8.9) by mail.nvidia.com (10.129.68.9)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Mon, 28
 Dec 2026 03:08:54 -0800
From: Zhi Wang <zhiw@nvidia.com>
To: <dakr@kernel.org>, <acourbot@nvidia.com>
CC: <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
	<alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
	<bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
	<aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
	<ecourtney@nvidia.com>, <apopple@nvidia.com>, <nova-gpu@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, Zhi Wang
	<zhiw@nvidia.com>
Subject: [PATCH 4/4] gpu: nova-core: firmware: factor out FirmwareObject::from_slice()
Date: Mon, 28 Dec 2026 13:08:18 +0200
Message-ID: <20261228110818.3098203-5-zhiw@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228110818.3098203-1-zhiw@nvidia.com>
References: <20261228110818.3098203-1-zhiw@nvidia.com>
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A0:EE_|SJ0PR12MB8092:EE_
X-MS-Office365-Filtering-Correlation-Id: 4c72e09c-10c1-4999-d8e2-08df64d3009a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|7416014|261223233116899003|36860700016|23010399003|1800799024|11063799006|56012099006|261009223027099003|18002099003|22082099003|261102123227099003|261021121427099003|261021123027099003|261022075727099003|261028144727099003|261026140227099003|261022115727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	dgqcnaCG5YvHuLYjs/w7Y0u6A30BXL2JhrpzVWf9ZEnvOGqSoPOEfQTA/WmdWT/y2zjDXCka+tjFF0xcWW8GTTB0xVBDH0rRiXAW9pDqe1yG6KOIeak7tb9nvX+0k0GWD1dxx37iyJJxTcx7yRAduNdp3/NRmMpBBSSS451Rg2EBICk+mZc9NygPIouffHVTgFYS5Nvch/I5qE0yug07Vq1XjiqayXpvL/QD0/On4N4gUqNh88/FGYXb7CkDKTWioafkRDXf7lu20XSk87VJ237yvuc2qFeim8I6gB0T5Zj1Wsea6l/LJlIDIOMsYa+zxivZVL/ktT5iVsJ8qMWvGcjP3TgTPoHvK9X769qPNgXFSUpS2qxRyqZrzbeJB6ddtVuURe8N2VEq6EZdECNIzrxTMSUJ6YX7rHCvgbiGtkfK1JE3HlUTFTqMSyFx/iNNqnZewyejyp5yxBIAW1UQxNoldNkHB/fKeamQ5jMiFtPecLDE2wDdSPj6JEHNxNxMvmrCHMr5XIZBHvSpBS36Zopl1dQg3Oe+Rw65EXkMSHeaDJ/TiIjCBnEvAJVos2QC+ATOL29XI3ozFLP/UpgnU/Y7Uv2AmC5+ibuNptp26WiBDbJgtmgGgR/H2SMa5+tdZSAqp3AEwGPIzMZ/o3kKnQE6jGdA3vJt1foe8KFsFhEPeU4lbUCa+zq0xbiPebdeDBWpoFxj9McliSolDYrrBg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(7416014)(261223233116899003)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261022115727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	vaen4JeCsMeYw/8VyZJ08skUO/b1z94GEU0x7Z4yuodJ95UvfVQ6kkTpjixBm9hnK5ZGod0UU93k5KiL5X7YFNOlALPaL+OB+jhXtJo48NPIuTtRJIeEElPTUm3anAK8JXIHIGZojuC2AKucm6PTiJr9XBCqbaA2WsHVusbQd/XE/PfeFXhLRwX6q+mJNkxySCWnSzXDlfrCO5mJdn7+g4AUC92L56w+C32rp4MIXp2v3f2SytuYJJI8JWBc23YlnJtEd828qoEHDkBOZLfeuxKxSagLdwkTJdGg7hSN5oaAsvFA72b1MOXBaky2XqJ1yp+oVXHG2TAODK6Dr95DWiKsOVda6BElKjeUcOA3eGhGtmkjivB1F42cDCk6gjDw5AAGk5bDlsF+NgwWB6s1s53jGk82699rfIelEkI/X+E2WeMoH3mnfGudUHkTh/zR
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 11:09:11.9121
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c72e09c-10c1-4999-d8e2-08df64d3009a
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF000000A0.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB8092

Booter and FWSEC constructors duplicate the code that copies a byte
slice into a KVVec and wraps it in an unsigned FirmwareObject.

Move the allocation and copy into FirmwareObject::from_slice().

No functional change is intended.

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
---
 drivers/gpu/nova-core/firmware.rs        |  7 +++++++
 drivers/gpu/nova-core/firmware/booter.rs | 18 ++----------------
 drivers/gpu/nova-core/firmware/fwsec.rs  |  8 +++-----
 3 files changed, 12 insertions(+), 21 deletions(-)

diff --git a/drivers/gpu/nova-core/firmware.rs b/drivers/gpu/nova-core/firmware.rs
index fce7dbff4cf4..402c91c5f65b 100644
--- a/drivers/gpu/nova-core/firmware.rs
+++ b/drivers/gpu/nova-core/firmware.rs
@@ -237,6 +237,13 @@ impl SignedState for Signed {}
 trait FirmwareSignature<F: FalconFirmware>: AsRef<[u8]> {}
 
 impl<F: FalconFirmware> FirmwareObject<F, Unsigned> {
+    fn from_slice(data: &[u8]) -> Result<Self> {
+        let mut ucode = KVVec::new();
+        ucode.extend_from_slice(data, GFP_KERNEL)?;
+
+        Ok(Self(ucode, PhantomData))
+    }
+
     /// Patches the firmware at offset `signature_start` with `signature`.
     fn patch_signature<S: FirmwareSignature<F>>(
         mut self,
diff --git a/drivers/gpu/nova-core/firmware/booter.rs b/drivers/gpu/nova-core/firmware/booter.rs
index cebbbb6ab90b..a589c90090d5 100644
--- a/drivers/gpu/nova-core/firmware/booter.rs
+++ b/drivers/gpu/nova-core/firmware/booter.rs
@@ -5,8 +5,6 @@
 //! running on [`Sec2`], that is used on Turing/Ampere to load the GSP firmware into the GSP falcon
 //! (and optionally unload it through a separate firmware image).
 
-use core::marker::PhantomData;
-
 use kernel::{
     device,
     dma::Coherent,
@@ -32,8 +30,7 @@
         },
         FirmwareObject,
         FirmwareSignature,
-        Signed,
-        Unsigned, //
+        Signed, //
     },
     gpu::Chipset,
 };
@@ -71,15 +68,6 @@ pub(crate) struct BooterFirmware {
     ucode: FirmwareObject<Self, Signed>,
 }
 
-impl FirmwareObject<BooterFirmware, Unsigned> {
-    fn new_booter(data: &[u8]) -> Result<Self> {
-        let mut ucode = KVVec::new();
-        ucode.extend_from_slice(data, GFP_KERNEL)?;
-
-        Ok(Self(ucode, PhantomData))
-    }
-}
-
 #[derive(Copy, Clone, Debug, PartialEq)]
 pub(crate) enum BooterKind {
     Loader,
@@ -127,9 +115,7 @@ pub(crate) fn new(
             ucode_id: u8::try_from(ucode_id).map_err(|_| EINVAL)?,
         };
 
-        let ucode = tlv
-            .get_bytes(b"BLOB")
-            .and_then(FirmwareObject::<Self, _>::new_booter)?;
+        let ucode = FirmwareObject::<Self, _>::from_slice(tlv.get_bytes(b"BLOB")?)?;
 
         // Obtain the version from the fuse register, and extract the corresponding
         // signature.
diff --git a/drivers/gpu/nova-core/firmware/fwsec.rs b/drivers/gpu/nova-core/firmware/fwsec.rs
index 059fdb37d5c3..4e04195bf288 100644
--- a/drivers/gpu/nova-core/firmware/fwsec.rs
+++ b/drivers/gpu/nova-core/firmware/fwsec.rs
@@ -12,8 +12,6 @@
 
 pub(crate) mod bootloader;
 
-use core::marker::PhantomData;
-
 use kernel::{
     device::{
         self,
@@ -206,8 +204,8 @@ fn boot_addr(&self) -> u32 {
 
 impl FirmwareObject<FwsecFirmware, Unsigned> {
     fn new_fwsec(data: &[u8], desc: &FalconUCodeDesc, cmd: FwsecCommand) -> Result<Self> {
-        let mut ucode = KVVec::new();
-        ucode.extend_from_slice(data, GFP_KERNEL)?;
+        let mut image = Self::from_slice(data)?;
+        let ucode = &mut image.0;
 
         let hdr_offset = desc
             .imem_load_size()
@@ -296,7 +294,7 @@ fn new_fwsec(data: &[u8], desc: &FalconUCodeDesc, cmd: FwsecCommand) -> Result<S
             }
 
             // Return early as we found and patched the DMEMMAPPER region.
-            return Ok(Self(ucode, PhantomData));
+            return Ok(image);
         }
 
         Err(ENOTSUPP)
-- 
2.56.1

