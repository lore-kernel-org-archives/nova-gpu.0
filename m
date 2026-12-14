Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797276955;
	b=Ktg6pV+9k/javP3+DqqjJYXc5rHaSqwHW65ziFCi024Gz6jHReRONDcfYHpa1/bCYF7j
	 euOGUvpDujnlif1Ny0xB6rrniiJwuy1pbr1PW0e/VAJqn3nZRSXOWs1qMI7zEMWKaGv2E
	 KJ1pikyZeik0b5c/NUNE9IIdAztB1r7WhaRD3uVA3+Jz1pYTy5m68dNev87WJsXAf/Co1
	 MrWahlFKLIiIzZZeSeLQwZg8VtH+JygbyXOAx8xfowLOLU7D0GJoU60tu3MpUr+ZELy/Q
	 SFXofA9SrPnPdNR8Ov6ei4GOFBk4PBd1hlVD21LTpLKnK40xRwdYr0e8QtU//pq/U+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276955;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-NV-OnPremToCloud:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=gkl4lEwEg+zFCBsuftUXut4W1eYTYh2cq368kZ6Xop8=;
	b=dscjwpvU34Ky6/UqTQEoyB2MNQJgN31somBFvhlLU2s3pon4tQHRRoyF4M3Q/Ozu2mhu
	 kspLuGepk5Qr31c35/nBetW5TswPUSchI69EuPXer4DTPCG7KtYlXyJYqcIbPbbEGLB1q
	 iRVj79n2zgox9/h68b1wPagHpv5CNbsWtU/GGfNSgIzDJv24PLzB0c7dMG9VOJYwS+11v
	 lE310nu522qXKNWUeIbpLvd/y/bC55KYS/CGOlkGlK+cS577JCLqVYRvSx0UtbGBbnTX6
	 JIG8vzTlaSmd8E5xAZhiV1fb5fgBQeEmTReL1Q93zaJhQOb3F8nd/B4Kc7ljy6tm/SQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cAx8gW42;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.38
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012038.outbound.protection.outlook.com [52.101.43.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C3E606A321
	for <nova-gpu@lists.linux.dev>; Mon, 14 Dec 2026 19:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9C3E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cAx8gW42
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eKqPkvQIJN9DYpR+qHRsjUYKqOWc7ptEgQ0pbvpFiQ/v1H2QDdhbDYq3phVZ/x162YwH+7ZYl70ShL5YcGr6kVhiy7mQ7A9cboYFPAE4Bu0XGJwkO5NAF89QDpa2xaVJBeOzf48aiTBMEfLi1En732JGczw9PvcDAuMdXkRy/OSTEn0p0P+EUq5HDrLGwUms4scU9Hqum0OcFoiitRXfxAU/zNjtv4S0gs1f8iMOlo4zknKFsQcfQkgKrMiMPdP/zdi11IDlCnQ+VrmbnjhYyll9qrhriypNpUus5NN9S76PK1LaQj5w6aMywSGpnHIOAOUNgjtAhWKpG1bAyhsiIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gkl4lEwEg+zFCBsuftUXut4W1eYTYh2cq368kZ6Xop8=;
 b=wmLkSqC4qn9MgTDp2PtKKAdhOt728AINsMB0P4fAZuHW2XZsCSmxZGuUkgutV4KdHubAUckoKWAmInHPLnxdU8+aN5Q6xLpSxn8QyFKorJ1ixQeQkikgzR0/fNZkyNMHOG2qBzQcxSaowfScPgr8fIJHetCy8PApFG4taytgfTKfQ+DeW3CJOdnmmmMI7dzOTNJ/Rjf5MgTYakAyQJBXJ9dfl1dXhqxKPF19PEUcayQd5QOF8ajVOGqVvn3iY1XFw83nG2riwlUzVMLRIDsOmObjmU27YQWIowbSEjcWFyUHl2yKXzGGj9ke9CLML5xj/XsS6C4hZfEzdjFZY/tLZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gkl4lEwEg+zFCBsuftUXut4W1eYTYh2cq368kZ6Xop8=;
 b=cAx8gW42oejbqPdg4j/2/rAqy3kNhbLslJyYBGdl/15FPrjeMIJmbaHaMuFNa4ytafF2iwWvTJvwTQMPE9JLBpMP1m72+4Vc+f4aXvS+XJFeW67k9UfKq+mjQtkTMV4cjRBh3fqeuoQmdwokf7Sb7VrlXSNG79tP7inPNo4RGjA2pQXurV55LEzoE31LYU++iYwMstptSK2t4DH43G/uPuUfj4mmszXqrnrOdbluaVZKx7VgB3cnkpJzRXyjEc35gG4C+zdNSoypkKOUL9e2qBZq0iY2ZTtpetZQa8K5LaRav7EcaTprNTEomhm2vZacNPy33LzXTUdNERev1rL1hg==
Received: from PH0PR07CA0060.namprd07.prod.outlook.com (2603:10b6:510:e::35)
 by SA0PR12MB7092.namprd12.prod.outlook.com (2603:10b6:806:2d5::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 19:35:14 +0000
Received: from BY1PEPF0002695C.namprd05.prod.outlook.com
 (2603:10b6:510:e:cafe::86) by PH0PR07CA0060.outlook.office365.com
 (2603:10b6:510:e::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 19:35:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 BY1PEPF0002695C.mail.protection.outlook.com (10.167.244.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 19:35:07 +0000
Received: from drhqmail201.nvidia.com (10.126.190.180) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 11:29:06 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail201.nvidia.com (10.126.190.180) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 11:29:05 -0800
Received: from inno-dell.home (10.127.8.10) by mail.nvidia.com
 (10.126.190.181) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Mon, 14 Dec 2026 11:28:59 -0800
From: Zhi Wang <zhiw@nvidia.com>
To: <dakr@kernel.org>, <acourbot@nvidia.com>
CC: <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
	<alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
	<bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
	<aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
	<ecourtney@nvidia.com>, <apopple@nvidia.com>, <nova-gpu@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, Zhi Wang
	<zhiw@nvidia.com>
Subject: [PATCH] gpu: nova-core: gsp: add missing parameters to GSP_INIT
Date: Mon, 14 Dec 2026 21:28:53 +0200
Message-ID: <20261214192853.2694035-1-zhiw@nvidia.com>
X-Mailer: git-send-email 2.56.1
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
X-MS-TrafficTypeDiagnostic: BY1PEPF0002695C:EE_|SA0PR12MB7092:EE_
X-MS-Office365-Filtering-Correlation-Id: 8e7b310e-0bea-45c8-7887-08df5a195c44
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|376014|23010399003|7416014|1800799024|56012099006|11063799006|6133799003|3023799007|18002099003|261009223027099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+TY3XjCtOewRiGqBWeHIyKa+WroOOsVTL1p8+E3hQ8vq4zO4aFSA338iHCmAzfx8FjsGCHnbWEithplvArCI8YLZhUGhbyC55RFTdzrHIaIId7VKhYzxDIkdsQs2GNRISlVzpAtcQZJOhF2sEZT8RnBRbxslUFl0jFW2Y2r0rN9pWtFqZDgayoufZClkZnblCfop8OACfbyKKoHm+EUeTi5gcWh8J/wy/sg3T4ISkQPuuFsTVkbX1B4RIy0BBCn+QwV9q/TH8NZ/cNJrYXZhUO++H+tMr7MMLoj31YrXGmJ+Uy74TTYGNXaBoKXtt5RNYxPEDBzRLYRzEZn9C9YiaHOku+jRuMYdEvOChFzloSNPimTQL2azPCUFydkbaR5WTwXAcd8fqAXCmAVdeqDe/P91E4QtHRhyExGTn/9DdaVBDjpxmOnzhceFKW9TD7cMJoHP49yoE3GR00H/9HjQvYQWcGCeRr8K4FhUCBybB5PvQ0sXCf6SRIwlfygkyY8x6i2xpgjjFhKXaNG08S5vIihg+fhP29NPRMV1rG6X5TPqnop4AxIdM3wq9hxQilH7lJqtDG5XsWPJ2XNFXpP6XG/8hVDx8uMs0dBBo5Eo4+m8bRzBVxuMcqwlqbuhGuB52H2qCpsiUL8QiPXyhnLRW1GZ4IGlTimyWC6CUcR+0IGHKocsJRzfRICKUmRS5KCmV8wwUbp6QI2rxBkXgCvmZg==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(376014)(23010399003)(7416014)(1800799024)(56012099006)(11063799006)(6133799003)(3023799007)(18002099003)(261009223027099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	2luvxH57lcrkgBdLMsTFjX0q1gKZwZiLR+ro2nvc9gcdhoFJtCnD+N5CTWETo/0/7X0ajGxxUq+S8s79f1uv7NPWXGJEnppd4MMmlVPISAtCVcmG0L1l6akxuB4cCTdUZaze3jTA0IS/28q5Un2s4ucsLx+t3GDmmKUuS8cZFtnI+hTK0xuRb/lutG3MakauP/psFhcao2f0tRwh0aMSIGRxaUEKdeD+yIpRPerd2pu2OCqXob8weRlhvuXsw9SrpqYmit1bx07h2Mbc45ewUkdd+d03nfP7PaQqC+DIUDEpJF7s4O6q2w8ES99osSMhu0lYjXHNKvzOerPWm9mUOcCKWxQES8JjahkNTQuRKC0H7NHPVlrXYtWZC9MkMqW3QIusbH/yjaTA7/PRKWVECcA2qkCuQTadZeQEeb84yW+4fihCRRJFC97p9Wqeq8ZB
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 19:35:07.8367
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e7b310e-0bea-45c8-7887-08df5a195c44
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0002695C.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB7092

The r000 GSP_INIT request omits several parameters previously sent
in the r570 system information RPC.

GSP-RM uses the host physical addresses of the GPU apertures to
identify CPU-only mappings in memory lists. BAR0 and BAR1 matches
are marked as register and framebuffer mappings, respectively.
If the BAR2 address is missing, GSP-RM falls back to BAR0 + 0x700000
(PRAMIN) for the instance-memory physical base.

GSP-RM uses MAX_USER_VA when sign-extending non-replayable MMU fault
addresses and fault addresses read from registers.

Restore these five parameters in GSP_INIT to match OpenRM.

Tested on TU102 (TITAN RTX) and GB206 (GeForce RTX 5060 Ti).

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
---
 drivers/gpu/nova-core/driver.rs          |  8 ++++++++
 drivers/gpu/nova-core/gsp/fw/commands.rs | 16 ++++++++++++++++
 2 files changed, 24 insertions(+)

diff --git a/drivers/gpu/nova-core/driver.rs b/drivers/gpu/nova-core/driver.rs
index 6b99e88e2090..8afe4e4fede6 100644
--- a/drivers/gpu/nova-core/driver.rs
+++ b/drivers/gpu/nova-core/driver.rs
@@ -82,6 +82,14 @@ pub(crate) fn bar1_resource_index(pdev: &pci::Device<Bound>) -> Result<u32> {
     }
 }
 
+/// Returns the Linux PCI resource index that holds BAR2 for an NVIDIA GPU.
+///
+/// Assumes the native GPU layout with 64-bit BAR1 and BAR2, so BAR2 follows the two PCI
+/// resource slots occupied by BAR1. A vGPU guest can expose 32-bit BARs.
+pub(crate) fn bar2_resource_index(pdev: &pci::Device<Bound>) -> Result<u32> {
+    Ok(bar1_resource_index(pdev)? + 2)
+}
+
 kernel::pci_device_table!(
     PCI_TABLE,
     <NovaCoreDriver as pci::Driver>::IdInfo,
diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index 850559576f85..743b00ebeab7 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -16,6 +16,10 @@
 };
 
 use crate::{
+    driver::{
+        bar1_resource_index,
+        bar2_resource_index, //
+    },
     gsp::{
         commands::GspStaticInfo,
         nvkv::{
@@ -206,7 +210,12 @@ pub(crate) struct GspInitRequest {
         pci_config_mirror_base: Key<u32, 0x0010>,
         pci_config_mirror_size: Key<u32, 0x0011>,
         host_arch: Key<HostArch, 0x0070, u32>,
+        gpu_phys_addr: Key<u64, 0x1010>,
+        gpu_phys_fb_addr: Key<u64, 0x1011>,
+        gpu_phys_inst_addr: Key<u64, 0x1012>,
+        gpu_phys_io_addr: Key<u64, 0x1013>,
         bus_device_func: Key<u64, 0x1020>,
+        max_user_va: Key<u64, 0x1032>,
         regkeys: KVVec<RegKey>,
         vf_info: Option<VfInfo>,
     }
@@ -318,7 +327,14 @@ pub(crate) fn new(ctx: &GspBootContext<'_, '_>) -> Result<Self> {
             pci_config_mirror_base: mirror.start.into(),
             pci_config_mirror_size: (mirror.end - mirror.start).into(),
             host_arch: HostArch::host().into(),
+            gpu_phys_addr: dev.resource_start(0)?.into(),
+            gpu_phys_fb_addr: dev.resource_start(bar1_resource_index(dev)?)?.into(),
+            gpu_phys_inst_addr: dev.resource_start(bar2_resource_index(dev)?)?.into(),
+            gpu_phys_io_addr: 0.into(),
             bus_device_func: u64::from(DomainBusDevice::new(dev)).into(),
+            // Using TASK_SIZE in r535_gsp_rpc_set_system_info() seems wrong because
+            // TASK_SIZE is per-task. That's probably a design issue in GSP-RM though.
+            max_user_va: ((1u64 << 47) - 4096).into(),
             regkeys,
             vf_info: Self::build_vf_info(ctx)?,
         })
-- 
2.56.1

