Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796067698;
	b=cMoZ6nFWQGBXiTIGmSlB/TFlzuRbpB7adj5uk2HVt7SnH7gJDs2Crn0j6OsQ0sGxHX16
	 hfweqwx1olEvOa3NTCuQZqjc6dHiOveS6Wsco8bD9HZux5VXuP68Lxp44tRe1uLULrCvM
	 ZKIij/I2ybxpPrFq9OyMtSkqURGezPVJJGbxW3K8/Yfj3GHWPWSve+YDIISyrHByH0/Lj
	 LkWGD79kLC0NP0Ei8yPDsRc1zK3dyOz+fih8sTObHixg89bBiI4N8+9Eb0RKTpijEiv7y
	 l0s2J3jdfyMyn4ev90UqwtFHRMdkchXkjHXoQKr5W+v7gVsIXZEQ9/OdBsBGENM7Jtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067698;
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
	bh=LSKlnxZcz62H7aD755oHf4SB84DsKj/loI4WL8/FfKk=;
	b=JKVJ520KtRhJcJsp6YGjh3ed9M//2BQkJ3jAHZXpN7nBXvFLRvbau/aTfHFqPfTbrOxN
	 2jRKV0WVpVrEPzGDErEdHtfSSK/G9J7d8WsQrhBE1i05oc6tkPDOHE4FZ7WXeh/xx0Fpp
	 8tduhjsAkQ9UrIqEs8wls1vdKcSyqdxPlKVa7bcyUahmvHTEi6ibvs/EB/sn8oFGMNi00
	 iiSNAbNmN3D6qTDQgPePMELbW7rZjhlweS/SswHE3REM5VJdlfmZCckkQ++xGVBs6pSuJ
	 /2c8xxEGgx9FxAr4T0g9Uetjbz9kHBFXa9sBFLnWWGRZ5C537dSOZNz9UvLeGJ+zqHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VtRxqQQ1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.17
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012017.outbound.protection.outlook.com [52.101.43.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 947EC606A329
	for <nova-gpu@lists.linux.dev>; Mon, 30 Nov 2026 19:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 947EC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VtRxqQQ1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GOYafRAb/DryXMKF8/+4xYWRAC/dEDn/i1s0sMkX19bQRn2COlkObACuTCbCzLO9qP19Fc0AcpxXHk2NBG589teTCuGXWsLWqo+7LGApc7FF3eonm2Ha1Z3RshOYvyJ4wfYciUlF+hHWAcTk/gsLeaD2njde4y5Ksgy9v40+MNffp9LaB/alHghYv+ZvQbwQwvLp43UQZ/XJyv3Mne1Mc3cLGdsGHY6eU3C6obSt7qe5YNedullEs7XqDwG0BJF9PNQ58hZogdzMz29/XkLZ69MqeGkl1swY4Mvph0aQ9wMCBwvrJnJl+FV9LalSU8b8c67HHht6LHq/zuoi+R1dcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LSKlnxZcz62H7aD755oHf4SB84DsKj/loI4WL8/FfKk=;
 b=jObrBYixBuAwFRsnGqj/pFfJ15Swwm8v7QlsbV1FxIm8R91vNTsq3SRUjcGgp9xu9Tj/7yDFLGdrPbFDguFG+4/5mTpS14pZ62yXX+VGNP1JqTYdMfHDq7xJDcgmjpfESsizBjI2jhl1aIowEkVlCX/1MlPk5hTwjKYajfkLMeqAShjm5/g3cz5KYsTuffTluY0yH4nq/DnWvVTCw8r8mtqGsadlT9+VC3Yh9icAMi0OfZOvOcWbXVkQR93li5/MGqMhGmCi0Q8CQbgLae8rifyTnlZzBdh9JIXUEUNO5/maZ1e0rS996pov0C+Otca1QVcoePDNniaySnfRC1Zmpw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LSKlnxZcz62H7aD755oHf4SB84DsKj/loI4WL8/FfKk=;
 b=VtRxqQQ1xwUJQ1o1esGu8ThJLErPVaSEto74dsMvAuzLKWKsAQoW1no4kGla23/swMXhrmb61H1XsECbdffB52T+fCgioNAz+Pn0tL0qkI6J6TDd01OcUUdzCk4QBnJRJNoZ5r89TDZGtRPxGfJ7C85uCbnl9psuYGxtsPfL9A6ijQ9S4QKbCxxT6wCtmRfkY4NBmEF2+UL+/LCpgMGccJpIEfW1hOajFIoG6kyapOynwXc+X4TZ9mU/uXdCbFxIPV2Pr3RfM7d96xDymGYI1VW0ivojsmystyRdt4ziNMsQtMnB0bjPYS08Fibmu2msi2vue+YJLI2/xx+NsOuYqA==
Received: from CH0PR03CA0340.namprd03.prod.outlook.com (2603:10b6:610:11a::28)
 by CY5PR12MB6383.namprd12.prod.outlook.com (2603:10b6:930:3d::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 19:41:32 +0000
Received: from IA0PEPF00000043.namprd04.prod.outlook.com
 (2603:10b6:610:11a:cafe::2f) by CH0PR03CA0340.outlook.office365.com
 (2603:10b6:610:11a::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.8 via Frontend Transport; Mon, 30
 Nov 2026 19:41:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 IA0PEPF00000043.mail.protection.outlook.com (10.167.249.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 19:41:30 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 11:41:00 -0800
Received: from ubuntu (10.126.231.37) by rnnvmail201.nvidia.com (10.129.68.8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 11:40:59 -0800
From: Timur Tabi <ttabi@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alexandre Courbot
	<acourbot@nvidia.com>, Eliot Courtney <ecourtney@nvidia.com>, John Hubbard
	<jhubbard@nvidia.com>, <nova-gpu@lists.linux.dev>
Subject: [PATCH v5 2/7] gpu: nova-core: read GSP heap variables from TLV
Date: Mon, 30 Nov 2026 13:40:40 -0600
Message-ID: <20261130194045.358943-3-ttabi@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: IA0PEPF00000043:EE_|CY5PR12MB6383:EE_
X-MS-Office365-Filtering-Correlation-Id: 35650a51-c6ab-46ee-1b71-08df4f19ee61
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|261009223027099003|18002099003|22082099003|3023799007|10067099003|56012099006|261028144727099003|261026140227099003|261022075727099003|261022105027099003|261021121427099003|261102123227099003|261021123027099003|261022115727099003;
X-Microsoft-Antispam-Message-Info:
	LYUd4uP6fOplFncVqOOZol/Xa3bH7sDxWiOZ7lut1uLFFZsRQCDsnIvSR/0VTL736Rz6UBBbl4VUW0Y3utfj+Clch0ENvsfszequji9qOnIYsqBFht+rkr3HUJq+mDZJDSXEZhq82WVJ/nriuu02oqqs0Dj5Jsnd240bM/e7T/bf7N/HMxRprDyOPfEGR1ZY01HRaWFrIA9PTjd9A7LPaWBYBxxS7WvaCJV8Aim6aEI90DnUn6FecSs4/5AqOB+Agx5crX+L3Moa1196zqnu+ULuT1sr2lWZYwUegaiZ1D51YBPPvc9lE0XNaEqHlJobs1B4LHZcHzGjchQxe+dCeOBxmIo1ANY/BFotD/ngpdc8+OvRGIuRkj/b6ScAB+rXV3eVWRcV2x+99iCFXK2J8RyPnEOhrsG/O7mXJ7WB/8Wlitj9eM5HhYCE1dOpz7LDs/9ZswvVzhQY3fU/VaLqpOch2JDfOHyLWW4pmyNien5sd7CMZn5Hd8uropVT3asNBQhcYxzMOygJCBvaPAWU5ad5s1twGoohEgyG1WAftTEEHgrt+cT5nrF6aLUItkULPsSWYgt/+b3D2OPpFMnWs61l6gwzVlvecrNYS+ldkei0mKPzIx8IA9ik7jYGc1iWIlMns7prW03ZmzmUyuKI7cDXP1V6rh2SIqqxGiBVuNw7sISY+YvbNUx7znAl2CZUwws7X5SUBqPNJUC51OU00w==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261021123027099003)(261022115727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	j+5+jNLfcNnqIz9kLWdx86HlZi2bChSA1yOwDDiLNC1p+0e/f09fwr2o8GCgMY1ayVgrAdKr5inv3RRMDwUlMgrlTyy+R9A3nBKPhcOeFUc9GXWzDSEXENXGRn/mmAn5y57tmIEpOPK0F4lap7kAigQV/GG6YhBlE62jNImjuLd8KbComIGoahZxXHQx7X237RL6qU2IrFr0QGhXNngsE3U7XDB/CG5SIVPcQb9fNiWatLjkfft8J+FIlyAm6uoEWz2LgYZPsrdG9zua9Uc7cbDGBcRfHMm2HBbmSp3wv3+GbOtZku0taSP6ZWrMyP+yzzYuplLho2oFfXLNdouACnSfSoPpSQCHLZ51i26bWqX1g1nN7BFHho4LK/3vZaxXcUgXT9xjOvnd9hTPZHsSUJhrJus9IOI5FmPz9zcHnyTueQxh5+5riXwEAIpLCpP8
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 19:41:30.0251
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 35650a51-c6ab-46ee-1b71-08df4f19ee61
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF00000043.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6383

Update Nova-core to read and store the new heap size variables from
gsp.tlv in a GspFwHeapParams struct, which is changed from an enum.
Also provide a constructor (currently unused) to create a GspFwHeapParams
object from the TLV.

GSP-RM firmware TLVs (specifically gsp.tlv) that are based on r615 and
later contain an additional six variables that contain values used
to specify various heap sizes that GSP-RM needs in order to boot.
These values are specific to each GPU and RM version, and are obtained
by scraping them from the OpenRM source tree, just like every other
TLV variable.

Signed-off-by: Timur Tabi <ttabi@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/firmware/tlv.rs |  1 -
 drivers/gpu/nova-core/gsp/fw.rs       | 33 ++++++++++++++++++++++++---
 2 files changed, 30 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/nova-core/firmware/tlv.rs b/drivers/gpu/nova-core/firmware/tlv.rs
index 6a9b318454c4..024b456a0a85 100644
--- a/drivers/gpu/nova-core/firmware/tlv.rs
+++ b/drivers/gpu/nova-core/firmware/tlv.rs
@@ -258,7 +258,6 @@ pub(crate) fn load_file(
     }
 
     /// Return a u64, from either a 32-bit or 64-bit little-endian tag.
-    #[expect(unused)]
     pub(crate) fn get_u64(&self, tag: &[u8; 4]) -> Result<u64> {
         let value = self.find(tag)?.value;
 
diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index c396daf06f1e..c74234a1a4c6 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -37,7 +37,8 @@
     },
     firmware::{
         bindata::UcodesImage,
-        gsp::GspFirmware, //
+        gsp::GspFirmware,
+        tlv::Tlv, //
     },
     gpu::{
         Architecture,
@@ -65,8 +66,21 @@
 /// build-time constant, so the driver chooses it, and this constant is the one copy.
 pub(crate) const GSP_MSG_QUEUE_ELEMENT_SIZE_MAX: usize = GSP_PAGE_SIZE * 16;
 
-/// Empty type to group methods related to heap parameters for running the GSP firmware.
-enum GspFwHeapParams {}
+/// Heap memory requirements and constraints for booting GSP-RM.
+pub(crate) struct GspFwHeapParams {
+    #[expect(unused)]
+    wpr2_heap_base_size: u64,
+    #[expect(unused)]
+    wpr2_heap_size_per_gib: u64,
+    #[expect(unused)]
+    vgpu_wpr2_heap_base_size: u64,
+    #[expect(unused)]
+    vgpu_wpr2_heap_size_per_vf: u64,
+    #[expect(unused)]
+    pmu_reserved_size: u32,
+    #[expect(unused)]
+    non_wpr_heap_size: u64,
+}
 
 /// Minimum required alignment for the GSP heap.
 const GSP_HEAP_ALIGNMENT: Alignment = Alignment::new::<{ 1 << 20 }>();
@@ -85,6 +99,19 @@ fn base_rm_size(chipset: Chipset) -> u64 {
         }
     }
 
+    /// Returns the heap parameters from the TLV
+    #[expect(unused)]
+    pub(crate) fn from_tlv(tlv: &Tlv<'_>) -> Result<Self> {
+        Ok(Self {
+            wpr2_heap_base_size: tlv.get_u64(b"HBSZ")?,
+            wpr2_heap_size_per_gib: tlv.get_u64(b"HSPG")?,
+            vgpu_wpr2_heap_base_size: tlv.get_u64(b"HBSV")?,
+            vgpu_wpr2_heap_size_per_vf: tlv.get_u64(b"HSPV")?,
+            pmu_reserved_size: tlv.get_u32(b"PRSZ")?,
+            non_wpr_heap_size: tlv.get_u64(b"GNWH")?,
+        })
+    }
+
     /// Returns the amount of heap memory required to support a single channel allocation.
     fn client_alloc_size() -> u64 {
         u64::from(bindings::GSP_FW_HEAP_PARAM_CLIENT_ALLOC_SIZE)
-- 
2.56.1

