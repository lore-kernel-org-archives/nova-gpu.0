Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797290720;
	b=tYf3xrmsUO7LeSV4hTokbFDPcClTtbSs5khv9o/n6yr7VQlEWyFQ7I0G+4ZdG4l+9zP2
	 jn4J+aMhiuP7YjBK0QqYskYxq3GV0B1Cppdar4pVSzZS+mQqn8Rm1HaqLU4Y29olpD4sy
	 4GRR91+S9V6yQjZWf8rdBow7U8ItMjvcoVgVsB8shCRknXpZB3/1JuOdxfHkC/GXB25Ei
	 yjCJF17nNlhnp57RqYXrTeNvf0+cv3AQ9+kxqu01Nw2XwbXaRgxl0kw1HBUV+Q54NCTrA
	 JkLmXT2Jj8Fkf27DRBQHriUruwvSJMlqmPKvwUKt+I0TCq5ay40e/PxyNc6fj0jhn0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290720;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 X-NVConfidentiality:Content-Transfer-Encoding:Content-Type:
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
	bh=085dkq9A9q3BgNv3Z2Aj85YnCp6bgBdLy/Ws3ODa4bg=;
	b=dw7NKa0AAUxIpAKfZq4Dfosan+NE4Ao8SIlMvGH4RGj2HJaRP5BY4jgwtPBembvUibt2
	 UyAJYL0KcxUYUMPtWTHz1wyEHAYsVwie6qq7mNVE113LSz6pIi3TfliB4j9NgDegrAFDr
	 rG4Qd8d3OmEgzIplYYwr/1Ue4KcVrddIOH5SjtPuR5F6klsapvMANOg7QxVPZ3pDRCjql
	 ExrbuezcJvvZLbrPRV9/56H3BeGv9hZdfGG4qJBT+9rtFsGkCdqsohn7JpMU05cyWdD5f
	 XPo/PH/9JH8XZumK/DOPhdxJ8tVDowB/6daTUkr0aZw8DqJPgce9CFg4Uepd/ebuvrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jA8xIqOQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.17
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011017.outbound.protection.outlook.com [40.107.208.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAAEF606A31D
	for <nova-gpu@lists.linux.dev>; Mon, 14 Dec 2026 23:25:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAAEF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jA8xIqOQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gHzPL09TMuyN4G4wCZdKHoDt5EnppB4jra0YnpO6SGE7odrMMgCYc7X0BR8zSZmfMoqhfaah8mjL0vg5Az+vMAabevfLStc8A661O7JWOja3SlI5TVsmR+3EmGquouOWqoAYF55CPxYMgrxEDIQyVfyqVqqkxVXevZJxD7xWvx3mbbhICOJSyRvJ9hjmCvMEUlW33lwxOQSb2BNPwQvql6XltoeDd25GiRiJyles5phspKXyE+JdRp+82V7Az3eo/sGyCv462z9EjqhDCx9GxPQgxLKw5ZcXkg0iteJBdWRnPz2aAMvvX/whT6Wk6g84Uh0Fw5rFXtPiRAcmpgEc3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=085dkq9A9q3BgNv3Z2Aj85YnCp6bgBdLy/Ws3ODa4bg=;
 b=xLoFcpYsPVbL/oxbWUdG0uvRlo0eUFT7Z3GBJejM1G+Q2vqZG4m/iYwGKNqCtx2MTr4KfazcFmfYMnkUm3tDE+Hcg+kwnSJTHFmBjWCBWjViBOSIzAUEDUJUxadlW4PW1GJzlYyoijo7ZtnVl0S8wZfaTHQ5Rlsud9nWw1opCfWojBSgxXMvj2TkK/BoXC3BhBLEF4YJdfqd2SuiVGzoxnI4OEsqAIyWEKYyHu9wCgv8MPc7tjxM1RieOvdG+NuXbuSzdbMk4shWf7uXTWwqGjxqsjBHEbo5MC7XBkXZTE/3sKK8BClJTD1cSB0HxVqsho0ytKKjQIIZkhwUdc1tMw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=085dkq9A9q3BgNv3Z2Aj85YnCp6bgBdLy/Ws3ODa4bg=;
 b=jA8xIqOQzLOO9Wwl+ZPZQKG9/cSM7ApxXN5vUCdSYf2LeWaduUSinfC3fVtWVqYUrElD18VFn/NHlU24XptAr8TFGgo6wl59e2WL/a8+deeHZvuil65S//po3mqIbcHiyLaZHus9ybudfBULzs1Ha/smi9S2KQiu3ln5jgKVPtXp5pC1fOHflUVBhG5WMhyC4peSLU8ubTmrvLpghnKu1a8f2DvMAuF3Y9CRCCz8+A1Phw+JagADAxNJRcC+VF1ar26RJLtxbS/7s7I93JefeFUOMYRBQKEBQYfsP5Z94ODA8lqBX2dGmhaQvcyHBm+6cR3pX4I7zmjMcm6Y9XXZlw==
Received: from CH0PR03CA0425.namprd03.prod.outlook.com (2603:10b6:610:10e::27)
 by IA1PR12MB9738.namprd12.prod.outlook.com (2603:10b6:208:465::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 23:25:16 +0000
Received: from CH2PEPF00016D4C.namprd02.prod.outlook.com
 (2603:10b6:610:10e:cafe::95) by CH0PR03CA0425.outlook.office365.com
 (2603:10b6:610:10e::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 23:25:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CH2PEPF00016D4C.mail.protection.outlook.com (10.167.244.121) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 23:25:15 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 15:24:56 -0800
Received: from ttabi.nvidia.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 15:24:55 -0800
From: Timur Tabi <ttabi@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alexandre Courbot
	<acourbot@nvidia.com>, <jhubbard@nvidia.com>, <ecourtney@nvidia.com>,
	<nova-gpu@lists.linux.dev>
Subject: [RFC PATCH 0/4] gpu: nova-core: create per-GPU misc devices and an ioctl interface
Date: Mon, 14 Dec 2026 17:23:56 -0600
Message-ID: <20261214232400.2459837-1-ttabi@nvidia.com>
X-Mailer: git-send-email 2.54.0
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4C:EE_|IA1PR12MB9738:EE_
X-MS-Office365-Filtering-Correlation-Id: 4aaa6cda-bdd6-4512-1e7e-08df5a398282
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|376014|1800799024|11063799006|6133799003|261022075727099003|261022105027099003|261009223027099003|261021123027099003|261021121427099003|18002099003|56012099006|261102123227099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	t6hGqkEQdHYNmGPeQ+y7Xq/OdjAD2VirMj2AMyfjF38HW3cQY4MlXuFUgJHwOrQnx5nzQyMZw/1CACIyhtyNSGpWj541XRP6XDBFtd4wenIn3JQTxq/A9wu3xB5iXAhCDofmu9A8HHNobZ68RZf8QYQrvUD2NWeU2rR0wRidB6/xsgVC38sKuTSNjfLM+cozh0vcku1iCJOsNQw8EWvBAJ0sF6BmuC6tcKcxptiYgGYwOec/4oVMH6YdHvMtZp+qQXGYGmgIrUqtEuiWazA31tIpRlord2GoaWud6shfkEuEucsDfd0qHs5S/zJrNXSZ5EjQJZJ7HJOh+h+aSZcPhWOyQ82yPYa98T+KNE4RHwHs3VvRsoLHDNQ9Gw78HCmQGpCfIKFL5et1y099+ZkDLHrjl3RY1MgikljD8w4JO6d+/kmeTuEOJh5VzKRbFI/uFi7LYjtPcUAsGW/W4JhzXu7pGySN11a4uq+S36bSs6LHkSvL6fybH334+NdkOGvvvHWggI5Ngk7271DY4uuZ0p9KB/ElZb2VhLgNJSjpEGCRpsrQbIgINpByftTxr+WT6ni0dw0dmTz4DTEQ+92LuXheOaWRmkve+ENw9ysxHxrhXcwfIR1wNaoYOvVhbviRUUpRcfKHky1aOqQNwdgsd6RYFdXVCQUrL1MWB/Ci8b1oWWiKcgcMoAhagejwFFwuyjZ/Q2p5bSS2RBy2MjHvmA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(11063799006)(6133799003)(261022075727099003)(261022105027099003)(261009223027099003)(261021123027099003)(261021121427099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	izhY4QVmbAESsRN9Qntkbs043CEtgqIkjgZ3yFdsADndNTEERM/8zMuaJpnpD4NugZvQWxsBPxTJrAOwRilKn+3acYLehzzZHO0K0aJ8hutZ9GdYQh0NOqPrOJjIP5FbV9ljI9hJwwSrPc0IQLwdLjBUVtvjsdISA7sh+ICNjBAENcTvSWwJJFBEPwadgSd3G3GwdfJyJqBRO3QnkM1BD+R7tGP1eKhzJSI6poLYYEcQ6/U3vy3rAV5zeuO88ik9Pta+F4vpOCgr1yiqvTjvn8ZIlIM5QK4Ag9IAt9qMrc0Hw7QSrWsr83SV3qMCmaBoqeSWbmh+iDNE7qRTpHJa5GAglyCAyaCPKCqSOGRSb1YGBntYk31Ikc3LQtFOnTNTImm/RKMGP+YIS7xqhMQFXogQxsJB0RnNC5CJxcfIUZZlmMPmMWwkb7DpzbP6Nc0b
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 23:25:15.7641
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4aaa6cda-bdd6-4512-1e7e-08df5a398282
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D4C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB9738

Add a stub ioctl interface to nova-core that is exposed via the misc
device layer, one device per GPU.  In order to make GSP-RM calls
or access the PCI device, the ioctl handler grabs a NovaCoreApi reference.
But since the GPU can be unbound while the file descriptor is open,
we need introduce the GpuGate mechanism for grabbing a NovaCoreApi
handle only if the GPU is still available.

Timur Tabi (4):
  rust: miscdevice: add support for indexed device names
  gpu: nova-core: hold the API handle in a NovaCore field
  gpu: nova-core: add a revocable gate for the GPU API
  gpu: nova-core: add a character device for each GPU

 drivers/gpu/nova-core/driver.rs    |  57 ++++++++---
 drivers/gpu/nova-core/gate.rs      | 134 ++++++++++++++++++++++++++
 drivers/gpu/nova-core/misc.rs      | 148 +++++++++++++++++++++++++++++
 drivers/gpu/nova-core/nova_core.rs |   2 +
 rust/kernel/miscdevice.rs          |  50 ++++++++--
 samples/rust/rust_misc_device.rs   |  16 ++--
 6 files changed, 376 insertions(+), 31 deletions(-)
 create mode 100644 drivers/gpu/nova-core/gate.rs
 create mode 100644 drivers/gpu/nova-core/misc.rs

-- 
2.54.0

