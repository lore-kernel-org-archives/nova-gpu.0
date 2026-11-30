Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796067702;
	b=OaZBfU7GHEaJ65itM22lw672aaAiirBVh99XXYRHIBhBmSxBV52qYPJtE9iWDeYnyhwk
	 /6PHJSe/mAiXhQC2pJL0tP0igUK714TxPfZvq0hdbzxMi/P8R663xlUWxS6J2H6hs9Mh1
	 RLIcnaowxK0U7Zj/R5ANwqVOYRpkkQWQXZsAQ6OtOtyRyN31XAfj50SHnohpEl9tRi3pa
	 PhCJCV2KTEdCzxJGciy9jRP1GUKcNz+JJzyAlYNvl8YIRGscQnj0lgXPA9K5B6DRrrwji
	 oq1Bly4SjviLV97ZM84HXKr37SBFuinkrq1VWEHz0bQi63Y2D1xu7OEgWDXZzplZjAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067702;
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
	bh=rjOxp/3m6OsaLUhbtGThBjF0v3ENBH/m/6cZfDBTQHA=;
	b=Eu2xEjCXFpPlqKI3ZPJy295AAzRgOQ6jJ/ACFfcVhNV/vLFtK2t8T4oOv20N80GTEQvJ
	 fnKOLd8YlsgfJoLA+THEaDFwYXqbv/5b7RbI7H6OoVZCHoNmSsdCmwZDDF/dVpDJGcHab
	 bN/Z0B55vv/Yhy+YCtPvRg19+V73/TjtUZSsBMsCDE9r/OC8J/AodET5JAILPamhFXmmQ
	 FR4IQ3STjOXUlWZ2RftIiEkJDpprntpJRdDzi6czDby964StMrCK4Jq0vgG4t3Yb5oJQ+
	 GmqjLC4U5ja3dJEtktR6b1LxDMkHQLqFXmZ33/3N+zXZ4obwOS20+vsCEV2JMfYJB6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ShMnX8Kb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.49
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010049.outbound.protection.outlook.com [52.101.201.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9005C606A320
	for <nova-gpu@lists.linux.dev>; Mon, 30 Nov 2026 19:41:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9005C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ShMnX8Kb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u2hEhRCUxqxwNURmuX4a/Q4/XD5N+RKtvj3j+cXwZ83zeL+i2E7Q8B8GPMUHK15f0LM8Ao9yWPPqnAJHRX4oj+JxLzrlVUGC3hKLX1/cvcizlIyUJf7A7doD03DPKBtEHdcpuAuNjqqID9MxdRGyleBIDIp771pnFuwegpb+y/BKvMNAtFoiBuif46jvJiMkY7ye+x54CuSyA+0EQUcrkH10nn7JPaEoTBv9hxNMOsJIhvXjsXGqFELnJljJnY6Ik1af5fx0pW7JtRsCMgZ2HoNMoyHtwAbiNnuCAOxH8/kL9GzlGgGICLbapiulXd/HKmd4S0hZocFxyYBsmxIotA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rjOxp/3m6OsaLUhbtGThBjF0v3ENBH/m/6cZfDBTQHA=;
 b=Htu3iSTJgFL04l8CmkA+Ijr/moD1KtYUT0yCTWQ6X1PYGXdBgarLfR5xWmlq30oSuKE5vwRrRahAPCj3Q/sQ2smXc8XYR3dn8Lp65Fr1E84f+kbRORVs0/06orqUVm8A/AleDKdR/phVJWOyX2rXZHJt9wVeO5t92Sw0FDL8RvX5wehjyY1edvCw1Hgds/W9hHJymEeA+sVvehTo8MmBNErOhHBextb2ZscaligL7CWIwsqLiYHsFldG1RC5z1BtMjsWuQ6IMWE/mf200AQL0yIgDRjil7bJICgVMjHj96yplJm20daDU1nf3MOt61lsI6EAiyPpdwTU5LRwNKifAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rjOxp/3m6OsaLUhbtGThBjF0v3ENBH/m/6cZfDBTQHA=;
 b=ShMnX8KbCEWoCG4TNpBvs1HH+/WF1tkkXRjJKoseM1nsnu+mO49GPgXZkef0UjvhsCibtmVH/vPXBVdD7nsj2HWzDtmZrZ7Tn2tDTsSTigrFHJN1nCQOcWCN7avtjCn8a4pqPBjNGfJDyZT+e/xmtOixRqaU0OdUOhCCtYctHgJ3ic+rPCPlFo+xbseMICbXp+KeeMNv/NeiVcUJy6DXxTytpvljNdlWD11fqYdjbDhMivSrJyULL73WCkv3nWe3SrNISJCH7JPkK63L1OZ5hcWW4yHP6QEuTX8wU2jqdCsqUkwDAsq0eTLG94IMTUO7clWcgxrngZX6HuXJzD/y8A==
Received: from MW4PR04CA0382.namprd04.prod.outlook.com (2603:10b6:303:81::27)
 by MN0PR12MB5714.namprd12.prod.outlook.com (2603:10b6:208:371::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 19:41:31 +0000
Received: from CO1PEPF00018869.namprd03.prod.outlook.com
 (2603:10b6:303:81:cafe::f) by MW4PR04CA0382.outlook.office365.com
 (2603:10b6:303:81::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 19:41:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CO1PEPF00018869.mail.protection.outlook.com (10.167.249.154) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 19:41:30 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 11:41:03 -0800
Received: from ubuntu (10.126.231.37) by rnnvmail201.nvidia.com (10.129.68.8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 11:41:02 -0800
From: Timur Tabi <ttabi@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alexandre Courbot
	<acourbot@nvidia.com>, Eliot Courtney <ecourtney@nvidia.com>, John Hubbard
	<jhubbard@nvidia.com>, <nova-gpu@lists.linux.dev>
Subject: [PATCH v5 5/7] gpu: nova-core: add TLV versions of WPR heap size functions
Date: Mon, 30 Nov 2026 13:40:43 -0600
Message-ID: <20261130194045.358943-6-ttabi@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CO1PEPF00018869:EE_|MN0PR12MB5714:EE_
X-MS-Office365-Filtering-Correlation-Id: 144501dd-b546-4404-1849-08df4f19eecb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|36860700016|376014|23010399003|6133799003|18002099003|22082099003|3023799007|10067099003|11063799006|56012099006|261028144727099003|261102123227099003|261021121427099003|261022105027099003|261026140227099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	G7l3ZAAdPkj/lqgKb4R4x7Ds4kKH8vWuseY+opBZiQuIO+qkfBqjSkx2dzVfAkFMejTwNsMP8CYl1SNGF5YE4JdLlhV6m9syCHMx0ywOnf3pHwISq/HruEOi29VwavK8ZXpL+GT91+S8dEqqtwYlP2Ntx7aT2qq0zzFp11UfPSiUESPNN37FHRDIjNdDIVTb93vH/bNAGziUhFTOgkUiaS86P2nSqiRIg4yGEdezgO+2UKc742zFChnQptfSLV65lG5d4ZM3Yt0wCnI+sj81PjsHWIiEGjU6/W0JZn5uezh793/SCFsL2DkaRjBCg2b8mbgxKFeltkxRu32awt15UgAAybVrvUupVj1xmF2os1aDByE9iwBjM71bMqY/fp9SOTO8+sm8eYVQveaR9W4vxSVWWgRWfP11FTA9drNL+s+gYJuupHwFoSyb72CK/J1Z4qzvxAagLni2qVBa6TO4gmbgVr91R4LsI50Pn6odKf3Ih26G8AVRQpcUtvIIIA7jFqWW5z/iJDJtPs+uCiTUiZkz0WvHg30Su1F9fMyMfxz/gzJdo4l3jxjBwT1oBIpyF15v9nSPQ6s1oi+8rzskQ+rgyGKfCuS0VUdAiKnTvnHi41daSaMkjQXKzWxydAgzrGjA4qrehGWpXRqD32eVHMHAKqBgBHrlHUSPFN45MnKFi1588jdqgM0vTzHGxtR8aEEXbc293UB6fsvSKSd3rg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(36860700016)(376014)(23010399003)(6133799003)(18002099003)(22082099003)(3023799007)(10067099003)(11063799006)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261022105027099003)(261026140227099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	XHRw2YqSH3U7uXmOXVCXbj0i/r0HjpjUcPrcV3l1LwWA9oQ9MbX2n2H2KqGhhh4PmGwFP2lyGm7tXK5sj/+nLBJW77C1BWKsXl21TQNAH5nLBkkpSDzbnRzOLkhU06pMhiQLTADGJDjDlOBJUH4YdtwO7D8K8l/kTzLbBFcCPFxcVz4hIIe4ouCUOG2g/lPxv71VwlIrFv3DZHrA8tMESmX2V3GKV0z7boxhugxWZOxNSllw4HmeFPESqh7WjjgHPMhYjaaOA0qaJ6GiDZEBGzyR9ElmOBL8C1ghDC8ox3OEiDL+NqqkgojwIuj27XpT4EiD31YT7V35QDf8AOS5YlRXWBiC0wh3k1SkLRGxpu+8Gq9UjGW+P2SdOaFvTY9mRMA8ns7lM2rPmr8bBI7M9jBheeTu0+ltM6H32uZKQy8qaoPyshbFUUVjSTZHzrru
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 19:41:30.7991
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 144501dd-b546-4404-1849-08df4f19eecb
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF00018869.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB5714

Add TLV versions of vgpu_wpr_heap_size() and wpr_heap_size() to
GspFwHeapParams.  These complement the same functions in LibosParams.
We add them to GspFwHeapParams because LibosParams will be removed
in a future commit, and the driver will use the GspFwHeapParams
version instead.

Signed-off-by: Timur Tabi <ttabi@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/gsp/fw.rs | 34 +++++++++++++++++++++++++++++----
 1 file changed, 30 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index fdb7f9625686..3b473d593d6e 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -68,13 +68,9 @@
 
 /// Heap memory requirements and constraints for booting GSP-RM.
 pub(crate) struct GspFwHeapParams {
-    #[expect(unused)]
     wpr2_heap_base_size: u64,
-    #[expect(unused)]
     wpr2_heap_size_per_gib: u64,
-    #[expect(unused)]
     vgpu_wpr2_heap_base_size: u64,
-    #[expect(unused)]
     vgpu_wpr2_heap_size_per_vf: u64,
     pub(crate) pmu_reserved_size: u32,
     pub(crate) non_wpr_heap_size: u64,
@@ -127,6 +123,36 @@ fn management_overhead(fb_size: u64) -> Result<u64> {
             .align_up(GSP_HEAP_ALIGNMENT)
             .ok_or(EINVAL)
     }
+
+    /// Returns the WPR heap size to reserve when vGPU is enabled.
+    #[expect(unused)]
+    pub(crate) fn vgpu_wpr_heap_size(&self, total_vfs: u16) -> Result<u64> {
+        let vm_size = self
+            .vgpu_wpr2_heap_size_per_vf
+            .checked_mul(u64::from(total_vfs))
+            .and_then(|size| size.align_up(GSP_HEAP_ALIGNMENT))
+            .ok_or(EINVAL)?;
+
+        self.vgpu_wpr2_heap_base_size
+            .checked_add(vm_size)
+            .ok_or(EINVAL)
+    }
+
+    /// Returns the amount of memory (in bytes) to allocate for the WPR heap for a framebuffer size
+    /// of `fb_size` (in bytes).
+    #[expect(unused)]
+    pub(crate) fn wpr_heap_size(&self, fb_size: u64) -> Result<u64> {
+        let fb_size_gb = fb_size.div_ceil(u64::SZ_1G);
+        let management_overhead = self
+            .wpr2_heap_size_per_gib
+            .checked_mul(fb_size_gb)
+            .and_then(|size| size.align_up(GSP_HEAP_ALIGNMENT))
+            .ok_or(EINVAL)?;
+
+        self.wpr2_heap_base_size
+            .checked_add(management_overhead)
+            .ok_or(EINVAL)
+    }
 }
 
 /// Heap memory requirements and constraints for a given version of the GSP LIBOS.
-- 
2.56.1

