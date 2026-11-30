Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796067704;
	b=aGENTsPl8M3PG5HOjzRkSJnL1zYx4ZT4W6WSmMehW1E4cMZMeSlO+qWsnwg3cLOBtKX5
	 K6QV+ncIraLnd2aD0vpMw8kX9qgnb3oEZ1DjWPxu6/1FSou53jJcBO7O+yr/2v+V9lnNv
	 /X9AVNiNT8WblkeCZlIi6g0ASz47EdMAmqrOo5kzY+k8FioYxC8cAmzOAMcwihP0qGg0n
	 rnzbDzqXY/80mSuTQa5R5jmZs6mucRL7cZcMlT2z5DOouMG4cB5/bNb8dBLQYq5NJ1Izl
	 QuJTTrdBz2cH1g8TgS8wCeKTU68seKcDpDOX2GcdJveYc6s9SKQuTCEf1KozzFCIvEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067704;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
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
	bh=w8GjSuO359cqMQ+elRmypmt9ReLHG9oR+kCKYLh3X6g=;
	b=YzOMQnzwiD0DVc48m7jyyQLgwOxVYTv7vMFC3FKQRgwIi96ns4jdDYh0a+KL5bSeoRgc
	 7gAYwVS9RX5eK7Lty0wU88oGBPIWHJQrvsu1P7X3yWe6Y4KDWeY7RpHGW5OpulBGRfEdk
	 LzVKsePHe2xYnZS913tPpvk8EmdtjTzg5QdlrNnvmTnSuMwKp1R4YetLCTOTtP3z35yzZ
	 VNyWsvbhVlqkySlATiztoNHaneo9dDnr0J6q2t50EsICR4ZT70NCruiNC01NRbxpgwCwh
	 i81xHJtIFNHKVAQKIK7HeLBWa5YRsa5H5Jbo6PVlMQuYq1C8ZLUrF4OrsLJ2mdNg9ww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=b2666WX7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.3
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011003.outbound.protection.outlook.com [40.93.194.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA796606A320
	for <nova-gpu@lists.linux.dev>; Mon, 30 Nov 2026 19:41:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA796606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=b2666WX7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OymaYN4KRD7l/GIzzJjRoBM1n0K+P1ocjK+AV5FingToi1auC+rvMTrEfHw0/TRbHoWSN4rVDsIcV0/k8CAy8eajLD0knQxPAbYHn06omDKrPewQ98HhOnYD6PXYoekkEeaJRMZSAYihFZa2NE/7rTH13RPsT5EfAHRhogHPV57QoXpJN0/+TUdULJY75L4OgvTkdyjbGGRJORuirRQSYa/Y4+DRtTal61b0utTreitBn1sGPbYwChmK226EDUAHKGCK7crqn0DG2wa9IaaaTNEETGI3hbkqUW8eU9dq56E/PYBUNG5Jiwj1lMLBgcftM1qhGh71KLPT866vNRt91Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w8GjSuO359cqMQ+elRmypmt9ReLHG9oR+kCKYLh3X6g=;
 b=iSPUzTuC5a09PRB32BEE7iRcLNzbKWgGE6w95Klg9iwYyt79b6KdK1BYd8abmYMQVWXepgNJURmpRHRnoxSKRULR70ZZbGukHsYOb6balGggzte3cs8v+dHv4LJsOVtxkcFeeCM5muRB7OcGZDSDQv2GqBlX45+89uPg9AB1UJO28fwTon1k/OhVB7qfrce7cAi8/i8JT8ofAdh+BpLaQSkMwKrFtT6womEOCNiChhlfEzb4myu5MgD7auPc4H4twVW8SmqQaUFvtk5JsZieSDdM+LKdjoiTAzt0r96TSdfxdYdwLhQqABBpagqvoqf9R96BpIkyRtTxPuO/iF6QrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=w8GjSuO359cqMQ+elRmypmt9ReLHG9oR+kCKYLh3X6g=;
 b=b2666WX7gJTjiwafNfdU/CUAzRCQMWxdAvSQ/V0LrK6Jkkluc4W9cTL6ZHmsKFsWHBRK0mbvxtYEDKxAE/yHMEv3Km5/ROrgAoSQuupl8DhKhs4onmLRJjHZzyOaO0ngO+n5YeNxlPeDo0yBWikAjyKehkF6rz3ai6Z+K4AjGNirp96ftwrWmH9RBm5Smsyc8WHnrSObeOGmJNdJqFMeaZO6ONToFitXPwXC4DTICRz2vC8f2Z98csNGGEFO3U13kuqb86L90jD2rzD3uxb/ob2EN/gMDrEcsVRQpHgW5QECo/VfGElmWM+duPQVANOjxqqxwVk8uLlcLS28HpwCxA==
Received: from CH5PR05CA0021.namprd05.prod.outlook.com (2603:10b6:610:1f0::18)
 by BL1PR12MB5897.namprd12.prod.outlook.com (2603:10b6:208:395::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 19:41:32 +0000
Received: from IA0PEPF00000044.namprd04.prod.outlook.com
 (2603:10b6:610:1f0:cafe::3e) by CH5PR05CA0021.outlook.office365.com
 (2603:10b6:610:1f0::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Mon,
 30 Nov 2026 19:41:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 IA0PEPF00000044.mail.protection.outlook.com (10.167.249.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 19:41:32 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 11:41:04 -0800
Received: from ubuntu (10.126.231.37) by rnnvmail201.nvidia.com (10.129.68.8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 11:41:03 -0800
From: Timur Tabi <ttabi@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alexandre Courbot
	<acourbot@nvidia.com>, Eliot Courtney <ecourtney@nvidia.com>, John Hubbard
	<jhubbard@nvidia.com>, <nova-gpu@lists.linux.dev>
Subject: [PATCH v5 6/7] gpu: nova-core: change wpr2_heap_params to use TLV values
Date: Mon, 30 Nov 2026 13:40:44 -0600
Message-ID: <20261130194045.358943-7-ttabi@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130194045.358943-1-ttabi@nvidia.com>
References: <20261130194045.358943-1-ttabi@nvidia.com>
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
X-ClientProxiedBy: rnnvmail201.nvidia.com (10.129.68.8) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF00000044:EE_|BL1PR12MB5897:EE_
X-MS-Office365-Filtering-Correlation-Id: 77be846e-f58e-49e0-201d-08df4f19efe3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|23010399003|82310400026|376014|10067099003|56012099006|261026121527099003|261021121427099003|261022115727099003|261022075727099003|261021123027099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	oAl2/GXDfZk1TDRcQqPr1z+1p1C2p7giD6UjNLEQKXJRSU/nAz5DNpmrvKRYhq+2p8ZQAIiFyFmBtNYpirY+L5AnIs/O5d3CIq5T5f7Y8PCXsTRs6MxOgn2mxACCk2+dy99Pv5hrOIX6iiQKY/EjTkXJimqVUM3s1u0kTgn8LVG9Wkv9X+qtUyYTkccX3mPWhB2tTn/IU95Jsvcw9bZIjUdBOcWFCx7chRZevYyX4KQtl5yKZZH83tGMgpDx4Ntbn5RC1zKaQupQe5mzFXDd2as0w5pQ9SuoaEE11i/dKPg7rH2YkAhhmngs7CsVPHhGhek/VhbehOlafcb3otVjEzlNMF1YNvd08UdLPr3wAXp0hhBCci6FK/h9xH3nL7mTEy3XefWaz7MTmozwgkattk/3U2pfQmqHehwo9DcdH5siHaxPzUZdhDIqKIMJUBpdgBT3zkQIBVLqCv2pNymWqH3CTXQ4DMla+FcG5MiehdU0UzIrlbg6A+KD4VkBabBcibaQ3rQ4NVajMa9arA7+s+N3obnG1CK4V1rw9Isa6iGDdkuW0kHoINROje6UDrIdProgl7wTd4ji46fMly3CWqDPW5d/8as1hqBo3vDMgSF0Pzjq/I+UqTscwrSUyHe9wah56TnvPAIFCvEIjGsU6oCc/wKgTbxLFYrB3NEhbRpZfZMNeQhwCIFBSml/q/Tmk5NS0L2vFcqIgu3Y8uDbmA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(23010399003)(82310400026)(376014)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261022115727099003)(261022075727099003)(261021123027099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	RB5pz6cNLHpdsAgjTnyz1LZHcVgVCggGYSNzXwrn7xwYuzyMn8B/gfEkIDQTEtVTTmBdrUDsInZWn9j7nzHW0jfKkssS1vnhf+1PsmqVOgJFpyDtkD4aVibs2mA2pDjWXTpPxIHtq/8f02gZtQMg8QX2uoNF9v+SYD7Mu23so4SWUJTMGR73Cnyp3Jigzn0kUZRn8R+bf1Ru4qUSUf6LbH3XefHo8ohZx0nTj5ijiPvNAtY/t6ZBoxk0cQO+sczWr9uj/RvtJUkdpezQHAuwZzKoppQScmfRux0ZIQAa+9qgWk2zSuv8/Zw26g23dJlbj9yfsOnaFaQfWWxd/ASnvJo6EZQSKXz7X4ZOzhdpQfRh8F017o6Lh1UnLaitg0h/Mzau/628TNYP9+z7zzE4qOvM5OgHb2zVGd+fQl3Esj7L17ORjdPAwglNdYFsPuST
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 19:41:32.5510
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 77be846e-f58e-49e0-201d-08df4f19efe3
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF00000044.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5897

Now that GspFwHeapParams has TLV-based implementations of wpr_heap_size()
and vgpu_wpr_heap_size(), change wpr2_heap_params() to use those
functions instead of the LibosParams versions.  This renders LibosParams
unused, and it is marked as such.

Signed-off-by: Timur Tabi <ttabi@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/fb.rs     | 19 +++++++++++--------
 drivers/gpu/nova-core/gsp.rs    |  3 +--
 drivers/gpu/nova-core/gsp/fw.rs |  3 +--
 3 files changed, 13 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/nova-core/fb.rs b/drivers/gpu/nova-core/fb.rs
index ab427c2dbe90..f1f4d1c30f9f 100644
--- a/drivers/gpu/nova-core/fb.rs
+++ b/drivers/gpu/nova-core/fb.rs
@@ -242,7 +242,8 @@ pub(crate) fn new(
             FbRange(fw_image_addr..fw_image_addr + fw_image_size)
         };
 
-        let (vf_partition_count, wpr2_heap_size) = wpr2_heap_params(chipset, vgpu_state, fb.end)?;
+        let (vf_partition_count, wpr2_heap_size) =
+            wpr2_heap_params(&gsp_fw.heap_params, vgpu_state, fb.end)?;
 
         let wpr2_heap = {
             const WPR2_HEAP_DOWN_ALIGN: Alignment = Alignment::new::<SZ_1M>();
@@ -302,15 +303,16 @@ pub(crate) fn wpr2_range(bar: Bar0<'_>) -> Option<Range<u64>> {
 }
 
 /// Computes the number of VF partitions and the WPR2 heap size from the vGPU state.
-fn wpr2_heap_params(chipset: Chipset, vgpu_state: VgpuState, fb_size: u64) -> Result<(u8, u64)> {
+fn wpr2_heap_params(
+    heap_params: &gsp::GspFwHeapParams,
+    vgpu_state: VgpuState,
+    fb_size: u64,
+) -> Result<(u8, u64)> {
     Ok(match vgpu_state {
-        VgpuState::Disabled => (
-            0,
-            gsp::LibosParams::from_chipset(chipset).wpr_heap_size(chipset, fb_size)?,
-        ),
+        VgpuState::Disabled => (0, heap_params.wpr_heap_size(fb_size)?),
         VgpuState::Enabled { total_vfs } => (
             u8::try_from(total_vfs.get()).map_err(|_| EINVAL)?,
-            gsp::LibosParams::vgpu_wpr_heap_size(),
+            heap_params.vgpu_wpr_heap_size(total_vfs.get())?,
         ),
     })
 }
@@ -340,7 +342,8 @@ pub(crate) fn new(
     ) -> Result<Self> {
         let hal = hal::fb_hal(chipset);
         let fb_size = hal.vidmem_size(bar);
-        let (vf_partition_count, wpr2_heap_size) = wpr2_heap_params(chipset, vgpu_state, fb_size)?;
+        let (vf_partition_count, wpr2_heap_size) =
+            wpr2_heap_params(&gsp_fw.heap_params, vgpu_state, fb_size)?;
 
         Ok(Self {
             frts_size: hal.frts_size(),
diff --git a/drivers/gpu/nova-core/gsp.rs b/drivers/gpu/nova-core/gsp.rs
index e487efd90b22..85ef94a8b5c7 100644
--- a/drivers/gpu/nova-core/gsp.rs
+++ b/drivers/gpu/nova-core/gsp.rs
@@ -31,8 +31,7 @@
     GspFmcBootParams,
     GspFwHeapParams,
     GspFwWprMeta,
-    LibosMemoryRegionInitArgument,
-    LibosParams, //
+    LibosMemoryRegionInitArgument, //
 };
 pub(crate) use hal::boot_firmware_files;
 
diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index 3b473d593d6e..8a3812cba89f 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -125,7 +125,6 @@ fn management_overhead(fb_size: u64) -> Result<u64> {
     }
 
     /// Returns the WPR heap size to reserve when vGPU is enabled.
-    #[expect(unused)]
     pub(crate) fn vgpu_wpr_heap_size(&self, total_vfs: u16) -> Result<u64> {
         let vm_size = self
             .vgpu_wpr2_heap_size_per_vf
@@ -140,7 +139,6 @@ pub(crate) fn vgpu_wpr_heap_size(&self, total_vfs: u16) -> Result<u64> {
 
     /// Returns the amount of memory (in bytes) to allocate for the WPR heap for a framebuffer size
     /// of `fb_size` (in bytes).
-    #[expect(unused)]
     pub(crate) fn wpr_heap_size(&self, fb_size: u64) -> Result<u64> {
         let fb_size_gb = fb_size.div_ceil(u64::SZ_1G);
         let management_overhead = self
@@ -163,6 +161,7 @@ pub(crate) struct LibosParams {
     allowed_heap_size: Range<u64>,
 }
 
+#[expect(unused)]
 impl LibosParams {
     /// Version 2 of the GSP LIBOS (Turing and GA100)
     const LIBOS2: LibosParams = LibosParams {
-- 
2.56.1

