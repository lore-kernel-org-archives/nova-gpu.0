Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797578663;
	b=RPY3HQ3XjkPqwl92s6JdzITRrOm9MZtNt1C00nB0LkCb5+2hqavtVJ2Cr0yoydtSRuDU
	 7oGAClKuwW5TPqRcHtRNS2jiUFfnV8GGm/zHCLvdqAzhXMiaI9mlGecW/l+TYFmK+iFQU
	 vk1QbDAw0PxpZLObO8EpuZBWhnYekWSF761Fk3g1uYui35mPPsqmE3o1YGh1ywxpHksoI
	 piz8HXw8LbmxSN9kQHZNwzPzdGMESF5+sXTOxP2pS3tm0hW3wUchXV57qysOD2A9EdzQs
	 aC3fM3Ou8/rMobIWaS5jHu4COsOJCIs1LzdRQBNZ4q6+ZFaTfQkkr/p8rINzubsNPGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578663;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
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
	bh=ZvcYQPwP+LAyzRgwDl/qfJkfmTyHhpOp4+wJ6mr6VvQ=;
	b=3f7hcQ7GykGXJCwLZ/wRblBEsA9hPIV9VGC9f+0MfijNFZeWU2neUOW9prnZXh78Yoqh
	 3DSndFbsD8zJw0FDo22h76Za7SGiPU+02OoSHB/xoJWB3/suyYSeZ5tktSya7yH1lIL9f
	 UuDghQppRyP7zYlirm3j1TkGHuwqvX2yp+JJcZVPDUYMWw9sfWls+kZKCsLX5sPI8AxxF
	 uEdKcRBlhAwXiPsh4eNC2e8xl1hWpe8ZyLqnbM3TISXjIpd5OS8QRtiWxH3WJ3aE1yI8U
	 mNf/CQnQ9ucUzlUkhwIQ4X0y6o8JFyU/YRSP+GusO2UVrDT9/dhtbC4fZQ3FCuBiIJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BejWV0YE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.7
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010007.outbound.protection.outlook.com [52.101.61.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5743606A32E
	for <nova-gpu@lists.linux.dev>; Fri, 18 Dec 2026 07:24:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5743606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BejWV0YE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Zehvxw4+OOcgraUVAMlzCK0v++yj3FREbFRUEg8IUvzPUnHiizR3g/nZ0Ha3GsYcCyRqCgGSwT1hRMIKMvtNUPzrZdgKAw+mwfwYySJddPGVfgPLKQimZz5pKa1B2oQ1A8v4U0kRS0SnPrNo9Ol/wI5SZdtarbtwoCsHt7V8wEzImF992862Vitei4U1BN9EJ+fQTHTP16+n772P9h+xqhEGNRTl8h01Y0WQl0FuHsua92H+Ybd0VkuyOzbBc4wJbrdgxLkgpAcyg1V2RsN+9kwumYtP7cr8rn/4yMHuxpegKM1gYDFIDnQi647WEqf0dFZGLJRCxPGc+VrCyCDQmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZvcYQPwP+LAyzRgwDl/qfJkfmTyHhpOp4+wJ6mr6VvQ=;
 b=dYB+Uq349E+7kRnA9oz7vGAAbLOgz++6qP+OTvm31N6GzGSvKOFrD8T4iJLj3LNJ9CBpEOj5RM7WBDwKpDQ17lMtv+VYgbJYsranVs4IDessKGHMLNNJUQQY2CAJqmxzm0pULL8YRvapXcfxR3kzh0CG/OCFFoo7bls6JvT6HLcDq6k4FeqXbNcIT7czENnCBZUDwu+JQBFo8uXS/kBPeNDoRGbkmMtOg2lUullBJpB2xQ4w3BUFj5gsuWHHYYMtexG56XHVkge8B3BJ63sAazbDOxiXHA4fH8kLre5l0XeOnN/Jc8mh4nFySZlkufXWHcWcbep9HoHnXXXcndO/Ng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZvcYQPwP+LAyzRgwDl/qfJkfmTyHhpOp4+wJ6mr6VvQ=;
 b=BejWV0YEkaS90w9OUx46G+TFTuVRJ102GubAFWSH0CHphCKshyg3OmTcnJEJRYRJ1XDm5zKUnTCSx9so2mRzvIQThePEmM6jqakt8qwGDVO6XJN76dehop7+ZU5oarPrYsWzCXwtrAc8vbsNd/TYH3vzwHY6lYTPY+B/vqtXtQEYr4vHK9KI/TnG9tXvuh//kqKlu1xd1ZQ2gc41o1XLxj0n4L5+kbhD0agRbyUZAJa8ig8RriZ+UeIV5FJUcL9SgsMt6ZuJzf68uGuRYh+4OEluOltlxHFm9tj9lovtDTDZtgnT24EjP71T6Tdd+0vicL8k0cchSegcKa+0v9sxew==
Received: from CH3P221CA0002.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1e7::25)
 by BL4PR12MB9533.namprd12.prod.outlook.com (2603:10b6:208:58f::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 07:24:18 +0000
Received: from CH01EPF000BE947.namprd02.prod.outlook.com
 (2603:10b6:610:1e7:cafe::7a) by CH3P221CA0002.outlook.office365.com
 (2603:10b6:610:1e7::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 07:24:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CH01EPF000BE947.mail.protection.outlook.com (10.167.244.139) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 07:24:17 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 23:24:01 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 23:23:46 -0800
From: Alok Kumar <alkumar@nvidia.com>
To: <dakr@kernel.org>, <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
	<rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
	<linux-pci@vger.kernel.org>
CC: <alex@shazbot.org>, <jgg@nvidia.com>, <yishaih@nvidia.com>,
	<skolothumtho@nvidia.com>, <kevin.tian@intel.com>, <airlied@gmail.com>,
	<simona@ffwll.ch>, <ojeda@kernel.org>, <alex.gaynor@gmail.com>,
	<boqun.feng@gmail.com>, <gary@garyguo.net>, <bjorn3_gh@protonmail.com>,
	<lossin@kernel.org>, <a.hindborg@kernel.org>, <aliceryhl@google.com>,
	<tmgross@umich.edu>, <markus.probst@posteo.de>, <jhubbard@nvidia.com>,
	<apopple@nvidia.com>, <joelagnelf@nvidia.com>, <ecourtney@nvidia.com>,
	<cjia@nvidia.com>, <smitra@nvidia.com>, <kjaju@nvidia.com>,
	<alkumar@nvidia.com>, <ankita@nvidia.com>, <aniketa@nvidia.com>,
	<kwankhede@nvidia.com>, <targupta@nvidia.com>,
	<linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
	<boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
	<work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
	<kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
	<peter@colberg.org>, <xinmengs@nvidia.com>
Subject: [PATCH v5 0/1] gpu: nova-core: add fwctl driver for firmware control interface
Date: Fri, 18 Dec 2026 12:53:31 +0530
Message-ID: <cover.1797576992.git.alkumar@nvidia.com>
X-Mailer: git-send-email 2.53.0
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
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE947:EE_|BL4PR12MB9533:EE_
X-MS-Office365-Filtering-Correlation-Id: 5ac6617e-73c9-4612-25d7-08df5cd7ed6a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|7416014|376014|18002099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	Hw7y4eAREeyrt3PoX2wrJPFLc/Y5IHj4e7difidUcJ6EjvT6zRF0F5ogy6Udgxz5Uws0JgVxOhC4vb/fO7nQy6gpsjitzGXhcGZ6mziNwU4FC8l97XsmlxDikLObafibiMEa/LVj6iXYkAy+sWUlLicftt+AyRBIgXYvhv40aZC4h7dzCtj8k63fjFrtuxKfTqXhxPCsIn0jkJggMSb+FfNsSB0nISmkj8PHhxKi2rBnrb+1J0M9d447QkXP+yyTysRMFE3RGFygHv/v5e+onyhhEb/b2HJcQ34pxWQahbvvM2WjCo2536Tl3RO4hpOMA59uasvPlVojHP91bjqABrli7Dy/ccwz8TBigXPNqSjJf4cQNhg5a3Zz04Ig7SiZ9BnFfAuhBkM/FY6MI1k6R2jpCHezSJjEyyKd7VtvMnaR4w2KMRTHNUvRtqcbnyjodFzcwJU7AO4IGm2qcDsc/xvdlfxLFYbNmz5M2x61Z/3O6L/pz8YgEN2W8VCWV0FLEXoq6KVwHQ0ibAC7nUnnnrRxBtHO+p1CwncNZk/tWlSAZ8m8z5wWVCPbqLWyNXELrwEabRMwGJWBiD51KRpo5llFn0MD8cCVZuS0+zm0tQvN2vtOjWCb8Mxfk7se/AjUe3uPn1elsIArNBgopcW/flZopDq/lxzSYJeAhCNsEb0kbF9bwAWY3ylCqRI2e+ik47uc7zBmdPTuM1HlpTm0wQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(376014)(18002099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3G1uKPD/tKnanJ1fAlH6dXMXDi6O2rmd3GDq/kuUF0+VUWyZ3VvzAqJWvTF7X/s4uPlYJK1dT8kW/W8737Y8MiANG9Q3cZjdWSi1grrKc/A5CnqI2tZAJKzxCklOvRIP3jd9dksF2pRLGou+VsdQ9LMFkDp26SL4rvpF/WJ+4rgcdwyiTl8buWGkXFTWYD4ZXAejrePq1Lym9QSGfHsUKE7cG+0L+mqZOSKIIOb35WMIC685T8jH602FOcF6nYJ0X7POqq7DnH+oW6rpVC5ZWcOVfV8nCiH9nNjG1AvlJXHnLqV1H5YM8mlBzbD/ZwFJX7KrwEE/ekbkYOEsyUa2FbKsJyI1OV7LXcqqs/RJj/DR2PRBhTa1R8Zj+LkTLWhiBzAFTLUi+sqrLsR6XyEFm0r5PPwfxsGra9b83PJD+PwJbbHiRL4+MR4d0XKOIkA6
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:24:17.9676
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ac6617e-73c9-4612-25d7-08df5cd7ed6a
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE947.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR12MB9533

Add a fwctl endpoint to nova-core for the GSP GMC API commands used to
manage vGPU types on a physical GPU.

The request path is:

  userspace
      |
      | FWCTL_RPC (FWCTL_RPC_CONFIGURATION)
      v
  nova-core command allowlist
      |
      | typed GMC request
      v
  GSP command queue -> GSP-RM

Userspace supplies the native GMC command ID and command-specific
payload. nova-core constructs the transport headers and permits only the
seven vGPU management commands for adding, querying, assigning and
deassigning vGPU types. Other commands and scopes are rejected.

The eight-byte request header contains a native-endian command_id and a
status field that must be zero on input. The response echoes command_id
and returns the firmware NV_STATUS in status. A successful firmware
response includes the command-specific payload, if present. A nonzero
firmware status returns the header alone through a successful ioctl.
Linux errno reports request validation or transport failures.

Changes since v4 [2]

  - Read command_id as the native-endian UAPI field.
  - Return the GSP NV_STATUS to userspace in the response header.
  - Copy replies up to 16 KiB into a single KVVec with room for the
    FWCTL header and firmware payload.
  - Require FWCTL=y for DRM_NOVA as well as NOVA_CORE so the DRM Kconfig
    selection respects the Nova Core dependency.

This series is based on: [PATCH v8 00/32] Introduce NVIDIA vGPU manager [1]

The integration tree, including the r000 prerequisites and companion
VFIO driver, is at:

https://github.com/alokk-nvidia/nova-core/tree/nova-vgpu-wip-20261218

Userspace tools

https://github.com/alokk-nvidia/vgpu-tools/tree/m1-nvkv/fwctl

Previous versions

v4 posting: [2]
v3 posting: [3]
v2 posting: [4]
v1 posting: [5]

[1]
https://lore.kernel.org/nova-gpu/cover.1797530386.git.alkumar@nvidia.com/
[2]
https://lore.kernel.org/nova-gpu/cover.1796197508.git.alkumar@nvidia.com/
[3]
https://lore.kernel.org/nova-gpu/20261124144204.19072-1-alkumar@nvidia.com/
[4]
https://lore.kernel.org/nova-gpu/cover.1793906674.git.alkumar@nvidia.com/
[5]
https://lore.kernel.org/rust-for-linux/20260305190936.398590-1-zhiw@nvidia.com/


Zhi Wang (1):
  gpu: nova-core: add fwctl driver for firmware control interface

 MAINTAINERS                        |   1 +
 drivers/gpu/drm/nova/Kconfig       |   1 +
 drivers/gpu/nova-core/Kconfig      |   2 +
 drivers/gpu/nova-core/driver.rs    |  23 ++++
 drivers/gpu/nova-core/fwctl.rs     | 181 +++++++++++++++++++++++++++++
 drivers/gpu/nova-core/gsp/fw.rs    |   5 +
 drivers/gpu/nova-core/nova_core.rs |   2 +
 include/uapi/fwctl/fwctl.h         |   1 +
 include/uapi/fwctl/nova-core.h     |  36 ++++++
 rust/kernel/fwctl.rs               |   2 +
 rust/uapi/uapi_helper.h            |   2 +
 11 files changed, 256 insertions(+)
 create mode 100644 drivers/gpu/nova-core/fwctl.rs
 create mode 100644 include/uapi/fwctl/nova-core.h


base-commit: dfa13f7b6acc81ec2088c3beded4ee2ea9bd0536
