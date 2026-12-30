Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798618862;
	b=EM54ktzOWIT2XY4jPzgWYlyg8Oxd8tVLQC+0+sfMxyn+3VUxEh/Ozw4lYA/8103JFfFC
	 mkzFSzQk4vI/1/gQmK2IjagbPAoFRfY5a04mMe9gC4yZxskwCl/GBeK062LbFwRX/3e2m
	 NvuOPmQYEU5ALn/cu/F/RlPXJcQWjOUzgxcZNOmy6xdSnbb6I2CBxLBsNtqWlvblFYhal
	 1MeHBu2+1080zeMLXhXYS80zv4OWYsLygZ07Ukb/IF1p95PyZVlKBMky2ZJolb1UNT/c+
	 lKAmy0hiIjtSgJt6WyFlNFKsB5iA1k5c6gAzepEBK33mTpF61BoSSj14SqmdGVX5k5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618862;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Date:From:To:CC:Subject:Message-ID:In-Reply-To:
	 References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-NV-OnPremToCloud:X-EOPAttributedMessage:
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
	bh=SFLpRHZsV6MnX+3qOiaDKu+gfB6iLOLeXfv4Cfla91s=;
	b=NjvH3VJ7Sl+CV87PmGGiM4VAW/y6tSuuiJhlpEkYGS4Jr8TSRJR9uP0AC5NaF1+V0Pac
	 MMtjzlWNmD6nqoKWFF6VDfpSzpjghstULulMRhljbMpFjWAjhFsk8gQzqN1D+4d6IDA7l
	 jPF7J4fg3hhHqp/8XRj1LcJnjFP2TybduFpo63Q5My6nxSrHKwPbibALKNgf+jX3ZDBH1
	 ukwaLhQlo5IejbPA3XO9cLIQHORTusupSVI1/TyfMfIGp1nclTEXWV7eQXQFnJypQYS0e
	 IqNeXY8PE9QI8am6AhIGDL1wMM1t3N8sTyWD7wIX5qtfOezaAzTAA5pHctDbOlNeDvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Yo1FQRNK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.65
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010065.outbound.protection.outlook.com [52.101.201.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C74E606A698
	for <nova-gpu@lists.linux.dev>; Wed, 30 Dec 2026 08:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C74E606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Yo1FQRNK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UEzcuQqSg+oHEqw5pibPix48O9ytLiZp3y83CkhgBZb4btZlsScvAbQPdlTcLv6GyxJVLs9NMo/P40fp7LFD9QU2Ae45aICcrkXqdV/bXDKNSGjS41wfyP1xS2G7Grn5z4rLaw9gwqg82qs9/XSQ/2kcuyPd9nxkB7mOMIxxi95F/DTD1hmu4PbZghzdUuFjVIVEi0fsfBYvT6YcmbZ5q+4/oUxooWVM3N3XT9l/LD5cdrPMmDOo16OxaLxE3t80J41QgE9lx0CovlLLUloph19PBWNAUEHquWDggfre6gT8jW97vSQwYd4vjQYG2UEdN/hOrMFQqZwTvLlEP36orA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SFLpRHZsV6MnX+3qOiaDKu+gfB6iLOLeXfv4Cfla91s=;
 b=uW9a/1N+yBA4KQLgwV1/a7XodBoCPciLM9bfgNCPBuPzi+hlPfT0WiEgnukZdm4K0Kft32lHZyQUqSaboLpOiQTu47uYMEhgKcY6FqicDbc/ZuFAyxbAHA2hd3yO0323K14eWRZHUrWYpieLzrfL57QUqh0n1uMcxHaPPD6wP2+5QUNgK4z61uCtCP2CDK0+CD1nUVbKjJKomBrtK3sfXYQU+lxTJDZyjIf2hrkWR8U6NcKA4mgUOT/sZvz/5FdhnhVKZg4g8UO0UdXD0m0GI1TyVrKP3ilksisQZ0s04u1T/dXc4IXx4LkUQsTky2r2hXyBrZHOhLX9yXdB3PbVPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SFLpRHZsV6MnX+3qOiaDKu+gfB6iLOLeXfv4Cfla91s=;
 b=Yo1FQRNKfkOkwxZ6qaqa8GVLcAhNqj4nhmqozngfLn0TaLn8ZvkpFFmV8GWRHXJs8XFT0N64KeScxoTGS9FCbA1KLDGYLYhiE/MOHN1/0o1CofGUW+TtzOwVCbzlNy0jxt/RazjWPDWuraR966e8qudizrIuXccEN9QOAXc2KgKj1G+/RwCrad/HvnhNcXQavNtrzsN1O291FrellT1aRz9sr1MnjPeZsf2/n4u71th0D3eEo122ehHrFjC4tlCkUjT2JEmWTpGOzKo/IirkEB5VUYfN1kpw7pa4Ugbpjt7t58Gg4+k2wF84gGKKoRTMnCsZDNWiKqLQUszjapWJFA==
Received: from CH2PR16CA0007.namprd16.prod.outlook.com (2603:10b6:610:50::17)
 by DSWPR12MB999178.namprd12.prod.outlook.com (2603:10b6:8:36f::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Wed, 30 Dec
 2026 08:20:56 +0000
Received: from DS4PEPF000001C3.namprd21.prod.outlook.com
 (2603:10b6:610:50:cafe::41) by CH2PR16CA0007.outlook.office365.com
 (2603:10b6:610:50::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend
 Transport; Wed, 30 Dec 2026 08:20:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 DS4PEPF000001C3.mail.protection.outlook.com (10.167.23.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.1 via Frontend Transport; Wed, 30 Dec 2026 08:20:56 +0000
Received: from drhqmail202.nvidia.com (10.126.190.181) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 00:20:43 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail202.nvidia.com (10.126.190.181) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 00:20:42 -0800
Received: from inno-x280 (10.127.8.12) by mail.nvidia.com (10.126.190.181)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Wed, 30 Dec 2026 00:20:36 -0800
Date: Wed, 30 Dec 2026 09:20:33 +0100
From: Zhi Wang <zhiw@nvidia.com>
To: Alexandre Courbot <acourbot@nvidia.com>
CC: John Hubbard <jhubbard@nvidia.com>, <dakr@kernel.org>,
	<airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
	<alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
	<bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
	<aliceryhl@google.com>, <tmgross@umich.edu>, <ecourtney@nvidia.com>,
	<apopple@nvidia.com>, <nova-gpu@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>
Subject: Re: [PATCH] gpu: nova-core: wait for FSP to become idle before
 sending a command
Message-ID: <20261230092033.35327e02@inno-x280>
In-Reply-To: <DNXOOSNPEYUF.1SAOBUJ600IVT@nvidia.com>
References: <20261229090952.3742729-1-zhiw@nvidia.com>
	<f7d72dfb-2f86-478e-9a34-b3c6c9c1a254@nvidia.com>
	<DNXOOSNPEYUF.1SAOBUJ600IVT@nvidia.com>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: 7bit
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PEPF000001C3:EE_|DSWPR12MB999178:EE_
X-MS-Office365-Filtering-Correlation-Id: b2c4e96b-3c64-42b4-4605-08df664dd3ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|261223233116899003|1800799024|82310400026|36860700016|7416014|376014|18002099003|22082099003|10067099003|261022105027099003|261022075727099003|261028144727099003|56012099006|11063799006|4143699003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	BYsKEo9MWep6Ei/aYxAKHdgNMVONpf86a+79ZY9wPvsys8n9F+/s682bsZnV3xHbbNhaCrNzr4hQQtWdNPi3wPwJBTeiQB+L2AOxYMSB1sG7PGk+sTs4SLwTmACTufqBjf0v297Jffxd2DSuOwBBpgWYZmpO1WGFE1JQotpozOdJSV4ffJfZDBMIFxinW7Br+Af++VQR/3LGDrthmqmRKmwbWrcdant38huo+F89o4cCdP9R+O+RfjdqNasfKwNxbPkl+etYHh52s/izn2ap8sMJodKI1anlfJBbSj9egWoWO1RlRvkDZk/v5GycTUXYzjgepYJ3oRvB4lae3zaN7HQrmP3nh90sS5mNRoFxT34WYCbSgD65mIYn4EUjC5vREk2SBi+9zZp1MGSUWLsW3+3htn2QD4l5ncQ4pb0Yh4I2MEy0FQa19gMH51KHbJmu9UhA6AQi4ORwKM7nZPh0vtgfoT2c81B7FWa1QZXPMl17sRL3FQieeTdAiK3/xaeC9MwChmVJNWroY8tZtsPe9G3csgeYX1O2IhNFuQ0ZkTgYEYffRyfojjoyc56/mbyJK5bx337BzatXWN4XdvTnjfUMNKsvIACArU3m7Fwg31uwllu3K96c5wnuECgX5Wa/kCpV/G3MR1X/CU1F77FlwmQfsLXETD8inwB1Th03M5r4+GyaB4K+UgRWBZ2z539HF/8VcwhOOzW3KYso6NaP8g==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(261223233116899003)(1800799024)(82310400026)(36860700016)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022075727099003)(261028144727099003)(56012099006)(11063799006)(4143699003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	yHlAsIJy93ILT6V0YBLA0VYm4EuGxFYzEBQ9K0pLBVRCsAPEqv6AYmiWz1ZJyXEryPj/0RwAubCQYb0nhxjA594kr3DBCDNtqyKMtfCPcucN+4/KTCudNb923m3DaWGyjY/6q8C6ttvNPKwopxzF5vASWrWHanda5XiG2lOpn+ylVzUFamA0ddNg05jrbmH334ZeHH2VryXGOHXueySUpLv/HHs/am7TeP6VjlQyUuCU8pDi30cMqtprlkv3E1Z/yqxvaHnyQb/SEXANX5nC7bEBLs4rzm0oUV4+ZRQ8/yL2K/1aWbcubY+wKZohuliacwXJqUV0vVQ2BgTOA3XzfFycnemWXT/YYxfSniDZTCNJAbGnuPLi3mT8pXzfYP0JWDSGWfzBVTqwWiqGczXymtKgH4I89XN0NEbDngS5qAchVJCjAqa+ipmhtIVVIwdH
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 08:20:56.2407
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b2c4e96b-3c64-42b4-4605-08df664dd3ea
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS4PEPF000001C3.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSWPR12MB999178

On Wed, 30 Dec 2026 10:42:02 +0900
"Alexandre Courbot" <acourbot@nvidia.com> wrote:

> Agreed, we should merge this before the clock boost series to make
> sure the error cannot be repro'd during a bisect. Zhi, can you base
> v2 on drm-rust-next?

Agree. Wait for my v2. :)
