Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796067697;
	b=kWLirmzX6dQrN74qhmCCko4Z9zzUGjsNHuVfk7HhkACyek9s+T3e1leALB3AjLpCTN5F
	 5iPtygLUNlxo93ZzXFknAC8W4dkJA5GB/6cCz7XFLLxCSMWEI4VIdZ2dgR0hZuD5nFqjK
	 pd1Qe7LvPMXIUyVvRayzdK3k7IJZmLNLzf9nh7/rn2UsGZuCKGR5hnXJCNEWKU+QMnyql
	 xvIP1z3Zpz6H92Fz8ks1VZElctaFn4DmX24+9vNvJWRQM8gOuA4Qk6VSqXRIpFwFGQ4uJ
	 vvpz74IrKOmBQtBhUmD2UL8/WXA2APOADVFKjYhdjxIi2BZwN2H26LviBkpz4H9/JSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067697;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=xY+7Kg818T55QWtuhl9h2O8LFzyv+4c6tVVkAsA3T5U=;
	b=Jmmh7hDvEQSAMj1/Sww9kRNWFGtP2zP+Sx2j8NOm1YiN0bQ4Ixb1RCJroXbl8aMbpPxU
	 53a1dQ7E/Qb5rl9soqZIVoxN7L39rlvEZSTN4HqFoazbujSE2QEZhoK3Bl4JS6fA9v0/9
	 RAAaHmhG2jb8DOdTjw/qvfk+tgI2bpxUydlAvnFJjUbfZt/o2IKy58HdeAFNXxh1nvQ8a
	 0yIaaFyMTk5iTki2115nFjohN3XjM44bbC2GK8Rkn9dRBHT2qraeiScP1AWOtl5wpAvZd
	 Mdl0dC5aqHRYOH07oH4MuH3jONLKdqRJRTwQVEC3Zk9mTzbIFVDDOFtNhT8V+tA2Alg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kGJLVYyz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.9
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013009.outbound.protection.outlook.com [40.93.201.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9643F606A320
	for <nova-gpu@lists.linux.dev>; Mon, 30 Nov 2026 19:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9643F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kGJLVYyz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AlWllXnzUe3utvmhQ9U8IDUwJiVjimboOp3oK4sBKD08JE0RY9aRGiqNUZ7hTvOqjRIYRNWyUcBK9vp/ZlHCnRzdH7ge4P5uAlo3XvLchqUic9bcgUMFl8pH0qT0PdRdvLhVfVW/DZ6hi27bHP3Ma1htyl8IaRtNuG+WEsESO77ajJEWw871gY+O+bHFcCDOAM4G9M2m9/O5uAMWaMOH2AGeLYNuN+uua+i8j9asl/2mLidLSf0h1klYEJoKSkJnBBYoc9mcNzJsvw0dEGmQsTYwhljUzpTBkYB5wRIHkLjk46w9X0rjLoOKL8cSoYc6q6R093FdynWaHs2TABW8FQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xY+7Kg818T55QWtuhl9h2O8LFzyv+4c6tVVkAsA3T5U=;
 b=qqJQhTaiEaWg8hAqrvIGOcfBHKVanmEYhr/sW8YrsGs5S8rxU3mcVltLvI/cx1IyXxBaCS0/6rEszo09SuPkcdESFyQumBzy6EXsJnQrLqJutiOQTv3q512bkzxUljHd3KxKvlEckOZ0x2Nx/OZS3NpKydRtjqr2o5EjbjgClHQAd/hY7q2DDun/FtrZ/rP7wuO/5N2WBm9n4ESBeCHsq1tCBBUUBa2CgA4dhmhIX0LKAGzSmBNJA8sPdcPPggyEtXzh1co8ME+7Uu0iQ5PXANY7x1h6dZpm0ogIY0NEAOVfUSQaNR1OoxTwo3/OMNO5cRfnwGeYpQqfh8ZvDes0Mg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xY+7Kg818T55QWtuhl9h2O8LFzyv+4c6tVVkAsA3T5U=;
 b=kGJLVYyz54XTU6XsIrJqQwkXfTBvRDpjxbcSlWaM13dyAsJ/lnk4giUayqyV4nNShcNrG9ZE3HCmflnJk/1DDyoGhbkG9xpuGdWvkn0Nem6XOlXrn6neMg6Rv4qDbUzvPq32ML1tr28c5sJu02+9XYUxienynYExksUaLm3jOA7WGV309THV2yNLgWbbnUU+ZXYK7lxA5RVLbhpKGBtbvfX4VXlp/8DnEZwPvWgWt1xPBoJOEj7b7cwwl68y0EvICq0eFtHKd+pUmA4LCpunLgW5Bin73r/Yy5h5G/5vTAVL1psYYKW/dSuRM83ou9jy3+AL3jRkokNvccWBqigIsA==
Received: from SJ2P220CA0005.NAMP220.PROD.OUTLOOK.COM (2603:10b6:a03:5da::17)
 by DM4PR12MB6616.namprd12.prod.outlook.com (2603:10b6:8:8e::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 19:41:26 +0000
Received: from CO1PEPF00018866.namprd03.prod.outlook.com
 (2603:10b6:a03:5da:cafe::62) by SJ2P220CA0005.outlook.office365.com
 (2603:10b6:a03:5da::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 19:41:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CO1PEPF00018866.mail.protection.outlook.com (10.167.249.150) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 19:41:25 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 11:40:58 -0800
Received: from ubuntu (10.126.231.37) by rnnvmail201.nvidia.com (10.129.68.8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 11:40:57 -0800
From: Timur Tabi <ttabi@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alexandre Courbot
	<acourbot@nvidia.com>, Eliot Courtney <ecourtney@nvidia.com>, John Hubbard
	<jhubbard@nvidia.com>, <nova-gpu@lists.linux.dev>
Subject: [PATCH v5 0/7] Transition nova-core to use TLV variables for heap sizes
Date: Mon, 30 Nov 2026 13:40:38 -0600
Message-ID: <20261130194045.358943-1-ttabi@nvidia.com>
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
X-ClientProxiedBy: rnnvmail201.nvidia.com (10.129.68.8) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF00018866:EE_|DM4PR12MB6616:EE_
X-MS-Office365-Filtering-Correlation-Id: 3d8a175b-77e9-48ae-3cb1-08df4f19ebe0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|6133799003|261009223027099003|18002099003|13003099007|10067099003|56012099006|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261102123227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	lK2QzTruCOQBDVjHS1PPI8MGx9pfyDDE0MKB2sxt861X7vZwr7OQ0dHQYyo0WepOQAe51j2ReWjitxlnDLFbCoXU8zzH8NsgdnB0H1Tsm0PACdjSCFAAErEUrxSb3N3EeBxmWjZPNysHf8BmwG/ABsKENxmEJeag7coJH9wViYXoBK8TvRXX/Uuqvi/jBe15HjKpOe5WXqesNdhE5m7cA1eK/1trLHSFv/luddoEQDDUEhaaew+mwG3Intom06bzBBe8wfVxUltxvH9wHea+lO1o8h/ju6Jeyqqv8b1Jj0FKCH/qTmwl80pT6SxXJLn9Ub18IVTz4Ud7mkWvPXtU947zdTsr7fENPhHAhxpsmf1xyHoxMXJ9CEOYP8KSZ1cRauNWqfekV0witjFxM1WOv42KFXxbPd0dOiJPzjmu8gnRAmYvFmHX5tKIpq2PrAE8jbR2wfrUCI1v/Sax6Fu9N4W+BLTnw6z6VAxcufFonj1NlH8e0p8hCrjFK2CqoZceeBXePwYYg2GlJRVajvG5UifomVyzHALV/ElkwWvh9/o0zcYQzWoEuXrOeQM1bMT6iQ17FVcTEk+7t+yRKmBEpf8NOiMORPDE5aO4QRIAIYn6TSIPayzWCQnadAya7bflaO3ktCThoIsVdbbwkp1nHLght7l1atZwI75KScFNOJES8/x306r1ZTtyDVrUGiSZjP0tHPAMoP5LmndejgWtyg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(13003099007)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	zHbuQpvP7zJBZvpr5DGbkFWTCUz3hy572q1WvpjUznYh2Qm+BXQ4f89rN0k0JffSetXA7UvbAPxdVCPGygbcPCaQG43zKm7LmfTEjVOWM9bBu/tpyPz3XxwvoV/D0MxSO+d7YLzer6ts9jMMCfMsNP91OlMxhfMZPuPaeyk5INRnG2uuycTzYyzOk8uNxTuiqpieci25e5PSQLwpeCVbwCsQWwhafsuvvUjcuJNWC1v6jdv9HCgfAOs6duxMcTB6FbiyiOFXeh0yCGCONE8S5LSYrE0YMeiqm8feONR5rZAeKGT3aeWYmn4E/Ko1SbwttRJGeujLFjACF1cLTVRXc6EOV6eJKt0WYdbZTJ1xvM+ntWeVQLQSHzpIxC4ombOngIPbLGgBs0LMu3kTsUyceib8Qe62G7o2MpNGK5jgE6Cau4ab47kB7jcxOBTi+Sn7
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 19:41:25.8939
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d8a175b-77e9-48ae-3cb1-08df4f19ebe0
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF00018866.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6616

Starting with r615, the GSP-RM firmware TLVs (i.e. gsp.tlv) contain an
an additional six variables that that should be used to calculate the
various heap sizes that GSP-RM needs in order to boot.

These values are specific to each GPU and RM version, and are obtained
by scraping them from the OpenRM source tree.

Note that although this patch set is necessary to support r620 and later,
there are other, unrelated changes necessary to complete that support.

This patch set is based on Alex's r000_rebase_all branch:
https://github.com/Gnurou/linux/tree/r000_rebase_all

v5 (changes that should have been in v4):
- removed stray comment in vgpu_wpr_heap_size
- used checked_add in vgpu_wpr_heap_size

Timur Tabi (7):
  gpu: nova-core: add Tlv.get_u64
  gpu: nova-core: read GSP heap variables from TLV
  gpu: nova-core: use the TLV heap sizes for pmu and non-wpr
  gpu: nova-core: remove heap size related HAL functions
  gpu: nova-core: add TLV versions of WPR heap size functions
  gpu: nova-core: change wpr2_heap_params to use TLV values
  gpu: nova-core: remove LibosParams

 drivers/gpu/nova-core/fb.rs            |  40 +++++---
 drivers/gpu/nova-core/fb/hal.rs        |   6 --
 drivers/gpu/nova-core/fb/hal/ga100.rs  |   8 --
 drivers/gpu/nova-core/fb/hal/ga102.rs  |   8 --
 drivers/gpu/nova-core/fb/hal/gb100.rs  |  41 +-------
 drivers/gpu/nova-core/fb/hal/gb202.rs  |  13 +--
 drivers/gpu/nova-core/fb/hal/gh100.rs  |  12 +--
 drivers/gpu/nova-core/fb/hal/tu102.rs  |  16 ---
 drivers/gpu/nova-core/firmware/gsp.rs  |   8 +-
 drivers/gpu/nova-core/firmware/tlv.rs  |  13 +++
 drivers/gpu/nova-core/gsp.rs           |   4 +-
 drivers/gpu/nova-core/gsp/fw.rs        | 131 ++++++++-----------------
 drivers/gpu/nova-core/gsp/hal/gh100.rs |   2 +-
 13 files changed, 94 insertions(+), 208 deletions(-)

-- 
2.56.1

