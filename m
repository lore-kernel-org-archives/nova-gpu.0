Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796067697;
	b=rkpFV/fc2ce6JYF+rfwliRdUOY3pC2K0VU6YHHRzIaoWGics1pXjcVcIwRJNhfU+g7Ny
	 9S4yWRP+RunnOHgyBtcn3EKBdj1+7mOBSyfotu/Fj94FuMs+qud4MecM/vudEiQtMecUk
	 Mtg2c2z7yIYlG8IxbtjdtS07d6prUblGnMenRUxuPdX/2w8NTLuovmJ33swhoy5migVrK
	 ZSmygjViyhNvFzwearAGlKTxW2MG/XihZENrO24iWQxM1da4JPV8+YitNU9jjFvnzpWht
	 lejEVxkCFGuAFGq7+HkKkZstpu4R2FzFRpyd8cWoUYvAD9Ke5/75ACMkWsfRvutwuwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067697;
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
	bh=hTfst9rp7ertK90guOYfuDGGDIE9wygbpFMBIvg0kwM=;
	b=ihDEjNhGT02/9x0lWNj+fOiZyvard2ijyTVOsAYcUs8E7gfAmUBqDQCQ9F/CoWDY1Rcs
	 4gj1bBJJeTHY9BnBLSllTrzSS4uLKVSSLscvShh2fBjgqz6iFX7WDSZelntZMfarENatD
	 Z6QqktsyI69eL4oPWaPzsJ7ux2jEfQMWClWWMNjYYCl+CQh7w8VCij99ktHOSSrDyDcSV
	 F53O7lYSjubprpBVf5V3FUNAtDxpibqAJtf9k1IQfI5GcS7Gfh8vH1dUCWTUBeoMz5odE
	 taQMn3HjMDQfqltNpMLTcEZCj+tp1t5DmeX5ce+gGa5QZUudom2vA1r86TE3TfprwHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="p/JzqwfW";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.57
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010057.outbound.protection.outlook.com [52.101.46.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF1F5606A325
	for <nova-gpu@lists.linux.dev>; Mon, 30 Nov 2026 19:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF1F5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=p/JzqwfW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mGn0gZUi/m6bmsHWnIOqZPo9UdjDarkeEruHyHi0CUFkm4kN46TZbA1UY7bqPLd97NL8C+gxtlCqBoe5xNKwdxAHM8PnegBBpJFT/fD1E0vAGnT83WBrPVUwPbv6uoeYkDMVJxnNSslQkF/l7IQRyYp3WSdRvaIzUu412njeUJYO5CkHqfLIAue7YRN0cWAashCUPYvIWDcVoWYdwShkAS7f2c+yeaQBb2OyQ6R217LiCbMxKx3fyjc++hxcQj4/dBElUSAeHhwIz3LUswIfLu8ujBUQ6j2Cjn9tjEXTsycjXdkFc0898rFHhNfPwZjQYbwavwjfNK2suLJmfehh9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hTfst9rp7ertK90guOYfuDGGDIE9wygbpFMBIvg0kwM=;
 b=Uo17zXKkJx5jvP2xbFuImFx+9g/LYX1nR9Gv+FJ2EBX+sB7dTEE0YjXUMKYkkOkyOeiVAzUCwr+iZBTvxQP1YRFAykGkvKfHMyl49ZymzgDdBC2DAqbsS+CtSrQZI9E5dEF6Eae7fHuYf6kC27nx95fNRxi80Gk18YWBLaSOb+47sXHXLmPVNT4dojMYY+X1xVp1Ml9adrtLhzG1Pw53WuTVj8GLyANDd5aarzzNRz8XRi3deg/VGb6WkDJH9AN2SR3FFjQ6w8k4wx4hUzaYArEa3jWy6+qJVztnLtsiO2a4FzyJ+l5KZEgQURF+66RwiGDCcT+Swwe1fYcoADVDjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hTfst9rp7ertK90guOYfuDGGDIE9wygbpFMBIvg0kwM=;
 b=p/JzqwfWe5Sk4pGuyNfisEctw5wzwLlEYfk40sX2R7jchlQoTl66v++p9d2ss3BL5IYSzIUZevtC/6SV0ZiLn6cqkgWKt9Zu0iAUsy7lV2ulF8XdoxaSQZpjquiCmC1YafWlLnUsYSFbFSnPrpB9PGMqR2lS73/sVCUL2/kWJmy9AsL7jT4KuO0mham/cAcvV80EynAm/HQfhBbxr2sRVBwM4XYStBYJm9GxosNekxU1uQ3oayDLmIsn11yl3AFPZqqKPAqJ2oPDNjp3YrnsK1u44HJXK/fNYVh1H+eaefa2DgFbB6xwRFEoAwYngAP4nxhCFulP8OjOTO7rQNcfFw==
Received: from CH0PR04CA0012.namprd04.prod.outlook.com (2603:10b6:610:76::17)
 by MW4PR12MB5627.namprd12.prod.outlook.com (2603:10b6:303:16a::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 19:41:31 +0000
Received: from IA0PEPF00000040.namprd04.prod.outlook.com
 (2603:10b6:610:76:cafe::43) by CH0PR04CA0012.outlook.office365.com
 (2603:10b6:610:76::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 19:41:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 IA0PEPF00000040.mail.protection.outlook.com (10.167.249.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 19:41:30 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 11:41:01 -0800
Received: from ubuntu (10.126.231.37) by rnnvmail201.nvidia.com (10.129.68.8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 11:41:00 -0800
From: Timur Tabi <ttabi@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alexandre Courbot
	<acourbot@nvidia.com>, Eliot Courtney <ecourtney@nvidia.com>, John Hubbard
	<jhubbard@nvidia.com>, <nova-gpu@lists.linux.dev>
Subject: [PATCH v5 3/7] gpu: nova-core: use the TLV heap sizes for pmu and non-wpr
Date: Mon, 30 Nov 2026 13:40:41 -0600
Message-ID: <20261130194045.358943-4-ttabi@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: IA0PEPF00000040:EE_|MW4PR12MB5627:EE_
X-MS-Office365-Filtering-Correlation-Id: 0129b7ef-df1a-4b87-0dd6-08df4f19eee1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|82310400026|36860700016|1800799024|11063799006|6133799003|261009223027099003|18002099003|22082099003|3023799007|260925022911599003|260925021911599003|261021121427099003|260925021311599003|10067099003|56012099006|261102123227099003|261022115727099003|261022075727099003|261021123027099003|261026140227099003|261022105027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	MlnYq45weJw8LAFD9MdoeWO15t+cMo2kPStmUShURmSSr8XxfADhrWoTye6TkEvQOIeVGSxC7wdvtC43hOZLAlqld+2Io5HxSkd+J1LlXZIOWkwc9HgI7xqtbFqB9l+ugwQeF18DJvw0ISZhwhI87Y3+jNsHDBZ1eEQnILBVWJLgVQ8l1PG5mUaijqfnp415fIkj8sboj2RKO/AgQs1Ixa+tKpXy88gHj7jLP69lglNqvuxToV4S+Cx1UbPv/yv9H+gMlSW8+9Ux1noa+n6gpEx+DuMw+937zGYLApkzyoy1/BPXRMbkNN9Q68w36bD7y2MbLGfnobjN0L1SEtbs9cgp8pPvPSbykxFhi2Y5DmoTvx8eRiYni3I+WMHxr+LvIXLLki0oTjNRTq1WU7jlRqbAJ6T6XE3g/eDa3xS+mjq/AU2TLsoFl/ieu7c9n6MYVWV+aMIjzPRRxVlr2gutdbvSM+xIUFcn+DykwSLQ6cY25dyZngdWne+9ifWBKh5jrjT8TNAD1I5xxGYy+4T/uGB17MlQ6BJ4JYf4+23IUYdayLtJ5ZKxR+RhrMSJ1RemwtDNK7xutgKbNDo4ZcKBfkZG7C9ZDA57VhC11fNoN8fPa5kqpQSeAuTOl2r8bj9eB+r/Pb4ACywYHQzH+Fm1jqwtz6KKfGUUDoagFjY36uLgyo1KOJbqQ1qEZVK5NrN2xjPwB/Bp+GEa9xNYoNIpzw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(23010399003)(82310400026)(36860700016)(1800799024)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(3023799007)(260925022911599003)(260925021911599003)(261021121427099003)(260925021311599003)(10067099003)(56012099006)(261102123227099003)(261022115727099003)(261022075727099003)(261021123027099003)(261026140227099003)(261022105027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	cCg/0/5PnQByZvED2i3QdQQJPncX9X+4BWDA1vbNaOQhAOqRLuIWgN+wlrI8OrBH8iICY6jjgmi8u1s/C2j1wkRbIV1bChq1UC60WPRxTRMre/PpzSBe1xpFJOQE7kkEDpSYRUAv/ZSUvC0T++W0QujkGYvLMbePbZDwD+cRWzJsvyK0i3kfpotxlQvFFFhTbfDRn7V65UztJoldOzt5m8KeJb3F6kbxgwpMvM1Co+xYRITjpKyXw+JbUXlyNrK7rIGq/zboewpwMpVKjMZIp0GNV7cuyUKuX7NosFAby0IM1tBw27JW/y9CKkCb4SDK9PjHafVXwQZuei+iy7R48B8xFZ4m9Cv5tbHZ/9ZCR4UGIxr2OxfmlpdkBQwKvW9eScZW5Gt7fvlNK0D0xM9yZ1OAv/PVTnkU1cwFZkkeh1YBm5f2SadQxxhAuHblofMH
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 19:41:30.8711
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0129b7ef-df1a-4b87-0dd6-08df4f19eee1
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF00000040.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB5627

Instead of using hard-coded per-GPU values for the Non-WPR heap
size and the PMU reserved size, use the values from gsp.tlv instead.

This change will allow us to remove those HAL functions from FbHal.

Signed-off-by: Timur Tabi <ttabi@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/fb.rs            | 21 +++++++++++++++------
 drivers/gpu/nova-core/fb/hal.rs        |  2 ++
 drivers/gpu/nova-core/fb/hal/gb100.rs  |  1 +
 drivers/gpu/nova-core/fb/hal/tu102.rs  |  2 ++
 drivers/gpu/nova-core/firmware/gsp.rs  |  8 +++++++-
 drivers/gpu/nova-core/gsp.rs           |  1 +
 drivers/gpu/nova-core/gsp/fw.rs        |  7 ++-----
 drivers/gpu/nova-core/gsp/hal/gh100.rs |  2 +-
 8 files changed, 31 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/nova-core/fb.rs b/drivers/gpu/nova-core/fb.rs
index b0c0b8fe6008..ab427c2dbe90 100644
--- a/drivers/gpu/nova-core/fb.rs
+++ b/drivers/gpu/nova-core/fb.rs
@@ -264,8 +264,12 @@ pub(crate) fn new(
         };
 
         let non_wpr_heap = {
-            let non_wpr_heap_size = hal.non_wpr_heap_size();
-            FbRange(wpr2.start - non_wpr_heap_size..wpr2.start)
+            let non_wpr_start = wpr2
+                .start
+                .checked_sub(gsp_fw.heap_params.non_wpr_heap_size)
+                .ok_or(EOVERFLOW)?;
+
+            FbRange(non_wpr_start..wpr2.start)
         };
 
         Ok(Self {
@@ -278,7 +282,7 @@ pub(crate) fn new(
             wpr2,
             non_wpr_heap,
             vf_partition_count,
-            pmu_reserved_size: hal.pmu_reserved_size(),
+            pmu_reserved_size: gsp_fw.heap_params.pmu_reserved_size,
         })
     }
 }
@@ -328,7 +332,12 @@ pub(crate) struct FbSizes {
 
 impl FbSizes {
     /// Computes the framebuffer region sizes for GSP-FMC boot.
-    pub(crate) fn new(chipset: Chipset, bar: Bar0<'_>, vgpu_state: VgpuState) -> Result<Self> {
+    pub(crate) fn new(
+        chipset: Chipset,
+        bar: Bar0<'_>,
+        gsp_fw: &GspFirmware<'_>,
+        vgpu_state: VgpuState,
+    ) -> Result<Self> {
         let hal = hal::fb_hal(chipset);
         let fb_size = hal.vidmem_size(bar);
         let (vf_partition_count, wpr2_heap_size) = wpr2_heap_params(chipset, vgpu_state, fb_size)?;
@@ -336,8 +345,8 @@ pub(crate) fn new(chipset: Chipset, bar: Bar0<'_>, vgpu_state: VgpuState) -> Res
         Ok(Self {
             frts_size: hal.frts_size(),
             wpr2_heap_size,
-            non_wpr_heap_size: hal.non_wpr_heap_size(),
-            pmu_reserved_size: hal.pmu_reserved_size(),
+            non_wpr_heap_size: gsp_fw.heap_params.non_wpr_heap_size,
+            pmu_reserved_size: gsp_fw.heap_params.pmu_reserved_size,
             vf_partition_count,
         })
     }
diff --git a/drivers/gpu/nova-core/fb/hal.rs b/drivers/gpu/nova-core/fb/hal.rs
index 99363cfb116b..e30eb7de2a1c 100644
--- a/drivers/gpu/nova-core/fb/hal.rs
+++ b/drivers/gpu/nova-core/fb/hal.rs
@@ -34,9 +34,11 @@ pub(crate) trait FbHal {
     fn vidmem_size(&self, bar: Bar0<'_>) -> u64;
 
     /// Returns the amount of VRAM to reserve for the PMU.
+    #[expect(unused)]
     fn pmu_reserved_size(&self) -> u32;
 
     /// Returns the non-WPR heap size for this chipset, in bytes.
+    #[expect(unused)]
     fn non_wpr_heap_size(&self) -> u64;
 
     /// Returns the FRTS size, in bytes.
diff --git a/drivers/gpu/nova-core/fb/hal/gb100.rs b/drivers/gpu/nova-core/fb/hal/gb100.rs
index 7e6dc40dff32..ff04cd25fad9 100644
--- a/drivers/gpu/nova-core/fb/hal/gb100.rs
+++ b/drivers/gpu/nova-core/fb/hal/gb100.rs
@@ -99,6 +99,7 @@ fn write_sysmem_flush_page_gb100(hshub0: Mmio<'_, regs::Hshub0Registers>, addr:
 )
 .unwrap();
 
+#[allow(dead_code)]
 pub(super) const fn pmu_reserved_size_gb100() -> u32 {
     cv!(PMU_RESERVED_SIZE)
 }
diff --git a/drivers/gpu/nova-core/fb/hal/tu102.rs b/drivers/gpu/nova-core/fb/hal/tu102.rs
index bf5967cbffd3..d3c3c1adb9ce 100644
--- a/drivers/gpu/nova-core/fb/hal/tu102.rs
+++ b/drivers/gpu/nova-core/fb/hal/tu102.rs
@@ -42,10 +42,12 @@ pub(super) fn vidmem_size_gp102(bar: Bar0<'_>) -> u64 {
         .usable_fb_size()
 }
 
+#[allow(dead_code)]
 pub(super) const fn pmu_reserved_size_tu102() -> u32 {
     0
 }
 
+#[allow(dead_code)]
 pub(super) const fn non_wpr_heap_size_tu102() -> u64 {
     u64::SZ_1M
 }
diff --git a/drivers/gpu/nova-core/firmware/gsp.rs b/drivers/gpu/nova-core/firmware/gsp.rs
index a2db7b6ba131..f1124238071c 100644
--- a/drivers/gpu/nova-core/firmware/gsp.rs
+++ b/drivers/gpu/nova-core/firmware/gsp.rs
@@ -18,7 +18,8 @@
             Tlv,
         },
     },
-    gpu::Chipset, //
+    gpu::Chipset,
+    gsp::GspFwHeapParams, //
 };
 
 /// The GSP firmware image, its signatures, and the GSP bootloader.
@@ -31,6 +32,8 @@ pub(crate) struct GspFirmware<'a> {
     pub(crate) signatures: Coherent<'a, [u8]>,
     /// GSP bootloader, verifies the GSP firmware before loading and running it.
     pub(crate) bootloader: RiscvFirmware<'a>,
+    /// Heap sizing parameters reported by the firmware metadata.
+    pub(crate) heap_params: GspFwHeapParams,
 }
 
 impl<'a> GspFirmware<'a> {
@@ -49,6 +52,8 @@ pub(crate) fn new(
 
             let signatures = Coherent::from_slice(dev, tlv.get_bytes(b"SIGN")?, GFP_KERNEL)?;
 
+            let heap_params = GspFwHeapParams::from_tlv(&tlv)?;
+
             Ok(try_pin_init!(Self {
                 radix3 <- Radix3::new(dev, fw_vvec),
                 signatures,
@@ -57,6 +62,7 @@ pub(crate) fn new(
 
                     RiscvFirmware::new(dev, &bl)?
                 },
+                heap_params,
             }))
         })
     }
diff --git a/drivers/gpu/nova-core/gsp.rs b/drivers/gpu/nova-core/gsp.rs
index 908d4ea72ad1..e487efd90b22 100644
--- a/drivers/gpu/nova-core/gsp.rs
+++ b/drivers/gpu/nova-core/gsp.rs
@@ -29,6 +29,7 @@
 
 pub(crate) use fw::{
     GspFmcBootParams,
+    GspFwHeapParams,
     GspFwWprMeta,
     LibosMemoryRegionInitArgument,
     LibosParams, //
diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index c74234a1a4c6..fdb7f9625686 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -76,10 +76,8 @@ pub(crate) struct GspFwHeapParams {
     vgpu_wpr2_heap_base_size: u64,
     #[expect(unused)]
     vgpu_wpr2_heap_size_per_vf: u64,
-    #[expect(unused)]
-    pmu_reserved_size: u32,
-    #[expect(unused)]
-    non_wpr_heap_size: u64,
+    pub(crate) pmu_reserved_size: u32,
+    pub(crate) non_wpr_heap_size: u64,
 }
 
 /// Minimum required alignment for the GSP heap.
@@ -100,7 +98,6 @@ fn base_rm_size(chipset: Chipset) -> u64 {
     }
 
     /// Returns the heap parameters from the TLV
-    #[expect(unused)]
     pub(crate) fn from_tlv(tlv: &Tlv<'_>) -> Result<Self> {
         Ok(Self {
             wpr2_heap_base_size: tlv.get_u64(b"HBSZ")?,
diff --git a/drivers/gpu/nova-core/gsp/hal/gh100.rs b/drivers/gpu/nova-core/gsp/hal/gh100.rs
index 91201b51030e..f43fbe3dd798 100644
--- a/drivers/gpu/nova-core/gsp/hal/gh100.rs
+++ b/drivers/gpu/nova-core/gsp/hal/gh100.rs
@@ -151,7 +151,7 @@ fn boot<'gpu>(
         let chipset = ctx.chipset;
         let gsp_falcon = ctx.gsp_falcon;
 
-        let fb_sizes = FbSizes::new(chipset, ctx.bar, ctx.vgpu.state())?;
+        let fb_sizes = FbSizes::new(chipset, ctx.bar, gsp_fw, ctx.vgpu.state())?;
         dev_dbg!(dev, "{:#x?}\n", fb_sizes);
 
         let wpr_meta =
-- 
2.56.1

