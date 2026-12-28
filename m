Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798456130;
	b=n93So4HEoQwnM9fh8g0HxdLQzV5HYaKzAUlUu/z8tqa6viQCf/bS97bF2Zhgd1WxSavT
	 nFyyhqJXjzxYd+ISxYwuIZXFunZjXqAXwyNmwsMmKouH8EwconXUYYbPe7bgk0895kPit
	 tKbkFT2O16vhdf+a95HTLcY3dfMCZ523H2zQIZFmgtwalvROuSamtk1lDDXCp8DibvWUh
	 eEb8Rm5zv+CYEkMiwUsS0f7I/5wOi3tSfqZ8Fjtz6KDeVPjIXR8y+naAeY4wf8dSH6Oix
	 2Qcp7dCP+E0lmTQD/z21KwtbUQU/XT8QF+J6Mz9gnw5+q5WYOhs9joYvqJrcEkQvIbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456130;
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
	bh=jZV2BPqCodElJcJ0iDN01kKIILbyL+fezUYiGWaNimI=;
	b=DIuiw6qERatpGXYjZg/7UE4ZZv1xziy76k7kTHZAS6FaMg/iJr24MYz86D6DkXhtlMow
	 +vaflNOyzDrROeltw6JYConbjnivmZL5qrian3ZXXYHA3azfF7yHq6xKWKuk10wfMMChr
	 bUzWpLaVZnAY7HLisdyzaQ0TBUkvv3/anRs0btGyHTgPsF+Kd3NbJpsJaXHL+fGS+aQG/
	 el0XLARH/u3oVwHCPuAJ5eYmRdkpH0SAT/SQqlwvTtR82o8jRNG/L4Q8AUz6ybdj9NFoY
	 LHqs40O98k5DJg64Zxrsu66Koui0r7w/K/2EgboZr/gaQZHH9c33zYwaVnrJR9UCspg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DFeowkMA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.9
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012009.outbound.protection.outlook.com [52.101.53.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C32A6606A683
	for <nova-gpu@lists.linux.dev>; Mon, 28 Dec 2026 11:08:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C32A6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DFeowkMA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FKB/yePRAycFq2TLBixqNI8dgnSPzj6/kQRbfS+0Pia8DAw0AHzLaGH30NBKp851M2JKsaIlDZ45hrZvxAZYhCmiNGaEUaLMJPToYWHPA0tZVworuU+a1urpcFiSbbpglPE0j4EaA3wW+Ly9SdvRztJGnr9UwYSOtj/ygAg95xaM3st98MjTFgxmVpfO6ZvOhI1hpfFiN1hNyod2NPsykyd/17B8rU5aFz2/DGyPJ9BpdZUUQ/l6p2G4gKamHzdlkSQmJw+R5fB1b2JVhc07T+gVKsNnq6Er/68GXeskiTeDNSNTqbMxtyN6sJfiK53pPxi6crLfiBgWw01Mi1DM4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jZV2BPqCodElJcJ0iDN01kKIILbyL+fezUYiGWaNimI=;
 b=oPEWIcUpzoI+RYkwqDjpsBM1MqeWpi/zQXN4awPtewhshbJmsMa5vgCDjP253Vix243RcOlSpeoj6Tv4ttW0rVb4Ei+LowN44MtLFsmXHYFPSewWrtWS7hIPPnvLvw66EgSOPdexPfjf4QrlGPvMNui9poawV5fXCAK6+XUGKqUhEOYwOgJXTkDF9IwoUA70TSOnLzFbWZFD1d7dtxi6BXNQoRI7888s3+nxcDgdwXKQjFbezBwJZGyI9zGU/DqbHHn53Gbd0fJM6/geq3MtSygwsCHK7uhOL+sAG9iwPao3loWpb4827SIC4S6QYhqFPs4fgIBtMKEXRD0U33zD6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jZV2BPqCodElJcJ0iDN01kKIILbyL+fezUYiGWaNimI=;
 b=DFeowkMAjwNbyddJ0suikVhedy4OCGtLDN2aPzNDvqLcy3PR86JIyDSILiqPtkeq5N1mR6iIlNDtVvC1bJXai6roz2WJfuTi8RPBLgI2rFsAEEaIFOYabJItF1DEX/ayLwyfqsjJYAI9OB9bNHy1/1fSnCN5XM0zzQW33V8HCLjdX29q1iyuilJ0iSG6rbRYuE4OQNjK4rBBScOBULalTFgKAXa4BSMHltvI4Suz6nyh/X8hEpvCCK9xF/8oBOYLevQzAUMDql6glF4976RGXcG2qETsejgqO0Ajm3Kp4NpojeLSNbbeHKcg6OPaHp7cjC8vVEHqjjFgMLCU2LydKw==
Received: from BN0PR04CA0197.namprd04.prod.outlook.com (2603:10b6:408:e9::22)
 by PH7PR12MB6417.namprd12.prod.outlook.com (2603:10b6:510:1ff::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 11:08:44 +0000
Received: from LV8PEPF00000060.namprd02.prod.outlook.com
 (2603:10b6:408:e9:cafe::92) by BN0PR04CA0197.outlook.office365.com
 (2603:10b6:408:e9::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 11:08:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 LV8PEPF00000060.mail.protection.outlook.com (10.167.245.139) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 11:08:44 +0000
Received: from rnnvmail203.nvidia.com (10.129.68.9) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 03:08:27 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail203.nvidia.com
 (10.129.68.9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 03:08:26 -0800
Received: from inno-dell.home (10.127.8.9) by mail.nvidia.com (10.129.68.9)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Mon, 28
 Dec 2026 03:08:21 -0800
From: Zhi Wang <zhiw@nvidia.com>
To: <dakr@kernel.org>, <acourbot@nvidia.com>
CC: <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
	<alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
	<bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
	<aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
	<ecourtney@nvidia.com>, <apopple@nvidia.com>, <nova-gpu@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, Zhi Wang
	<zhiw@nvidia.com>
Subject: [PATCH 0/4] gpu: nova-core: FWSEC firmware path cleanups
Date: Mon, 28 Dec 2026 13:08:14 +0200
Message-ID: <20261228110818.3098203-1-zhiw@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF00000060:EE_|PH7PR12MB6417:EE_
X-MS-Office365-Filtering-Correlation-Id: b85770c5-19a2-40c2-e96d-08df64d2f00a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|7416014|261223233116899003|82310400026|23010399003|1800799024|18002099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	V4rxEhLQjc+OhkLzMM1475vqiLxd0J6KO2Q23ukDpoSIdzUICQPwTaLzFZ79rZ9Gm0+VZRKwUyIq2iL2ioNdPWjYoVAwyCkiFBwcNNxEfY5NB5zldYrq/5ptAv4ERR+WPLr2SYhfoqIX/Nke/naJuCUlnrG1JK6fGTB6sPMMqpINyx2bVDlMOZUOS6SCBi2Xm9tPN/LtClyKodiG3IrjG4GNXHANB1VhYUeOxNjJSWTFl142l10Ohy3IeewXOCgNKAmhvK2S7ZwdQn2OjkwkCoytuR9Zqw94pFBz6Bkps4hnqYuEtqmEpwNB2+gZXsSadUxes5odWaKKxjZxUtUWcAItsH0mSJ882mkpxOdebhkQvc/ENL0p9Fix8hP1oUEgF9c071XhVuHd6F68xZMhSsvmTbXwE0/tJsZWJJt8vO+dxmdP+fwCgjxSangMJahWPW/zD7ZYjT5E56OsB8eRKIwh+kDhZeJ8jsaEvddkHZIs/vK8yUk5Bf7FyOABxT4G6LFAH7MJopJ3s3guR3zbVpTbaOi6g9qV0xX2y74aN/xS15XHpdNuZg1ob1YZzf/wh/x6Gv+g3XM/2r7B0WhPZKkLBZ5Rn7Pyh+DcaE7PWHe3183O27Yt27S1+AfWUTCINRV655x89JgAIgSXjc/F3ImbWLre4IQ0sCTKAtVdNoS0PALLiYOIYZ6ap+MAeGl/TxuSEPFJwHd8gamoicPmbg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(376014)(7416014)(261223233116899003)(82310400026)(23010399003)(1800799024)(18002099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	qJgIaTOh67/m5aKVXfthSyMHZX1NW7ISEz72LpMMb3T//66Dq0UlcnSyuo1v2m4c3uFosW5k+eqUy4q4Hyh/H7zYQqm2XTpdoMkzDjW9b1qWjL++OUAGNeMphmA7SNHjK0bx7HgOLP0yokdHxeSMh9KOpF8RmazNt3LxOt9DVgWnrCAyPVrnkHXFVi3JeH8W/tMjHwl6DKyt/GYng+zwfYWOBV/ieBqM9ZJu2AomsjT41NjiD4Mw5rtevF6KIHRtYvkak26w/YRJ/eOlc/tNb0UBcvTDwCo05J/oDTXfOV+OtFO2JXt+kuDMn6FpfdHeAQ0Ovr0ZdkSGyXu/wEKwg4ckUvs1vFw0uZPqEe5FMUu9NNFusV9N5YKjQnBpppgwXag5qHD0yWI6r0cD+3+Sf/hmYr651+t5SqDayNFrvtm92eoIpnomU8l0n7QYGpqO
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 11:08:44.1261
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b85770c5-19a2-40c2-e96d-08df64d2f00a
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF00000060.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6417

Some cleanups on FWSEC/firmware path. No functional change is intended.

Based on drm-rust-next and tested on TU102 with Alex's R620 v1 patches [1].

[1] https://lore.kernel.org/nova-gpu/20261225-nova-r620-v1-0-868a276c4c1d@nvidia.com/


Zhi Wang (4):
  gpu: nova-core: fwsec: rename ucode_dma to ucode
  gpu: nova-core: fwsec: parse the microcode descriptor once
  gpu: nova-core: fwsec: check command descriptor sizes at build time
  gpu: nova-core: firmware: factor out FirmwareObject::from_slice()

 drivers/gpu/nova-core/firmware.rs        |  7 ++++++
 drivers/gpu/nova-core/firmware/booter.rs | 18 ++--------------
 drivers/gpu/nova-core/firmware/fwsec.rs  | 27 +++++++++++-------------
 3 files changed, 21 insertions(+), 31 deletions(-)


base-commit: 4c6c8016103647fb3e65f99e79c089ada317940a
-- 
2.56.1

