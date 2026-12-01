Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796112984;
	b=TRNdIlNMcOqwLqxSbl5wDR95YalV4AR+I9hE4mhgbIqKX/odyPKgQsdSIBPtWA1fX3Qh
	 zdr+UAcBDlDiOOwTvQ3Vy0qLve/iQx9z9WZLGaKxtBPpm4czkUOseyNrv3X87PUZbysQt
	 LlQQf5COr9QOoca9Cr9+ddoTMyoELyDWeK9BGuyf8WeMk9ffG50bRIYcpkQdAYDB1MDwL
	 FAfP8Sd8aMDgYTivqkXiPo+tJERaiz670n4HJj6bpJGerYPenXVU6JPi9zqvEXL9MBbE/
	 gAq3TV6IM5KqU6ONtQDzP7T0awzyYQHaoZ+xR2uGG08XEYX5d2Oa7XnYttTBc1BwIQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112984;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=5zQNywDrEbIaqBwnEVb96gu7fwTK6YhW+DLVXJzh6Wk=;
	b=g397u36WjQ10zfbzjKl09aHVYslk4IaX7aUXNRFqDjK7/HdMoWhWQY91fNJ5BED3zUVS
	 DR8qpmMyN1UX2JWejKCu6MOKnIPXsSwIb8eP66rQzNlcL6S9FMU/PXNb3ckEJOpG87QTg
	 ngpghnFCDEeDaA9s9ZRN2D55iMvrucsG/DS4Eu8e7nhUkpbdE6VhWrXmQ6GbCL9xMBHQi
	 Rs+R7VYoWFEERnFyepJok1a7J/JlZAY8hV3Q1UGbm/Q26B9k5HMvmgES53H/ZJBc118Mm
	 5xnG6+lQvn4l7Ezy/BPzMQLYuWKQ8A2tX/MEIUndJQCtFzviuzuWBiBj2yIksIpWAsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iVgNRLq1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.37
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012037.outbound.protection.outlook.com [52.101.48.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AF36606A696
	for <nova-gpu@lists.linux.dev>; Tue,  1 Dec 2026 08:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AF36606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iVgNRLq1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GonnBzIsbZUYFcUDyJBxUeeIRPuZP/jlUUmH7CKxTyCQMDbKMIRaVJF3JIk09gsiXG//bFJ3raCK0tXZWaUNUEP70kho56g9RM1PrK5eIsRPmuoWEaStWigc1v0JuV6CXDmz9OS0ZhkZ65NB/watgBR3hk+8LKLN7ama2iDJCO1lH0nCnN6C+TzHhZuulgfFqqNIy0ZYW4ni1CotcCXs8UYfmaVZkfBo7YGUE3mNVecHvNv0/eTbiC/9Sq36/JqDA8Xr1q/XJFCyS0RHgMOCZ5RgoIym8dA+Zh0oQKPJ0q8cWWRkZkOeWn/Q8roTfMz7yClRlIMSTM03tfq7VFmzAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5zQNywDrEbIaqBwnEVb96gu7fwTK6YhW+DLVXJzh6Wk=;
 b=Km5jQqb33FGLfVIpbjWK9a8l3NbRlicv8Oof2Q8Je2rzXoRJG7civHfPR/YsOEdQH3GCUDhlWtN/vCBUXzFi9c8OMpaVICzMTttJUO+MqGhCE5Okb1N+wUoToe5G2WBPRd2WJTCeuZdKBwszgL6Bss850KyLD20Nw/x6UrSF+v9KZmKyBs8NpA4csGNQ+SecYfK89wIIZP7VsjGshkSkl9W9SvlHWfLZr4dHi94vVpGJ7DJIWjLi/pmjQUfDXSXQ7EMtAz5hjddMkPeuVQqccWF93I5XcGzxi6gD76zD176tx3nONOVLTO2LxyidODNosgCgw9Q7cqBvCqJhNRSBYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5zQNywDrEbIaqBwnEVb96gu7fwTK6YhW+DLVXJzh6Wk=;
 b=iVgNRLq19kieSi0d5mjCPHN8NsvVKDxFw9IEdcht+JA2eQlBFw7JNBS35iEaaM7AskXRPxKyVfZszUWmc0ZOA2VV1o8oJveTvqKKLE0acvVoZR6yNZFMWfItI9uHpPQIxoCY9e/inzp/K5yOruDekz/fAtBWXSMIMIu7voXL7va4/9MY59xxyCqhCgnT19mWI2rEcBgtPgIyWNA1ebp9cVaQ1GYAt4DyDGyUvJfZz7/IUW2ILxe0v2wSYyU96ehWY7FTS0GBiFyCAOa+DrwP46XvpXfzDxRS/VzRBHAXrNQMu8KzjF4DAwzwVUUFnyTIUGXDO7T6e37wsXLO9J+tuA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CY3PR12MB9606.namprd12.prod.outlook.com (2603:10b6:930:102::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 08:16:09 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Tue, 1 Dec 2026
 08:16:09 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Tue, 01 Dec 2026 17:15:51 +0900
Subject: [PATCH v4 5/6] gpu: nova-core: gsp: logbuffer: add
 RetainedLogBuffers::is_empty()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-nova-r000-staging-v4-5-de45770a47a1@nvidia.com>
References: <20261201-nova-r000-staging-v4-0-de45770a47a1@nvidia.com>
In-Reply-To: <20261201-nova-r000-staging-v4-0-de45770a47a1@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TYCP286CA0363.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:79::10) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CY3PR12MB9606:EE_
X-MS-Office365-Filtering-Correlation-Id: 6c076715-b7b9-429c-5846-08df4f835ab7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|10070799003|1800799024|366016|23010399003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261028144727099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	XY3O7ytUWbYDrGZSNPZAQiNsJ+yFF0n5WkAOzJgIlOe2l1heX8R0kG1k+6A4PR18ZR411/jKfWWEPKkvGbXm0uet9QA2/rv0YsX107v/wTiOgukoX4vWgRHNH9t5lpEGbY39ZFOdbkSj/LRPPMhn34JDzPfma8I2ZdDwYoxu83kAqtko4QNHDZ4A6n4u0tbg+rCfxWlzrMKbCYoj5nW7q8EZmjqOjsQPLZiC+6NKBlSAto4OA5AbtsBls6RS3aiDuAwwOaVKC7KQtz8hRmesC8/sJHiqNtrR/MbqvefuBaUFvc5tfnGAwexpV5upLVNB1cON/v0DbtWDAuRymJkn6ig9koTQOxBELkImprHzCsQ0BhGQ/b4CO6bYb80LfUeNQ47+MIGymgC1rBCgxw/ZSitU62Q/ZZWfAFrS98bPA0eM4j3hCTUxc3MczIKihGnh5zB3yuqJDIYiSCXq4b5P8VT04Pgr0kIkK4LiBBzKjT+E3r1qokdm8aLj87Mis37+I/GV612H0JSktx3Pp2v121cUrjEj/Ffh8/n+0w4kELnHyzi3UG7jEE2TfkhWZus5cxTarhovtuHGZV6yLFf24l3SQeXm18DkZMBk+MavT9T4YhsG8ky7cdAHHhO4LTO/kH9faGLA+dhPlC0JGRl8+9jiPIH04IdOEy+gLE75V6g=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(10070799003)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cTBHNXY3VitTUGltZ0xISFIyblliemhaUVhFZ1FGYW5XbUY3bEhhMDgzUk5h?=
 =?utf-8?B?RUtYVWppQnlFQ2p3TTZ3RWtMM016VTV3N3ErbHAwMm5sb1RtYVVCK0w5cUN2?=
 =?utf-8?B?MmE5QTJBem5pTXJqUmRFWThYa1ZGMjJYOVVOM3hCWU5NTnRhQUVlYTAwMUN4?=
 =?utf-8?B?SkFMd1ZGYW9JbDFpVU9TWnlablJkS3E0cTlCamZxbXF5dWRSWng4OGdGMFZv?=
 =?utf-8?B?YUJMT2xLWEMzZ0ZCMDlyeFBRYXRJRXppUE5FV3UwSXZNUGRHdGliUTVsdk5h?=
 =?utf-8?B?RUd6RzF0Vnc3UnpPQmhCMi8zc0dhdm1UbjRYd0o4Y2tLSWhqbnJMMS9sLzRZ?=
 =?utf-8?B?am5Sc3ZPNDZ6cFFZZmVzeUZ2a1ordWdVZW1idHVYUlY3bURsN0U3TW94NlJF?=
 =?utf-8?B?eER4ckhxY0ZpVktxZkROMXkwVUtlYnJaeGxwTUxFRWVocnkrZGFiNVVwbkI4?=
 =?utf-8?B?SDZGc2xHb3JPSkNENFZxM0pDeElGU3dEMjgxSnQ3N2wyRVNyR09aa0xlUHlw?=
 =?utf-8?B?d2F3dFZ3T05uUy8wTm5IREsxcG1JZzJYaGF1cWlEaU0yZFk3M2djUUpGcUhR?=
 =?utf-8?B?eGNSMzNpam1CWjF6WUZIWFJ3Q2NMSTdYaU15NFlySUE0QWh4aTI0bTg5TGxH?=
 =?utf-8?B?cnkxME42eGF0MUpUQUhmU3dYUTNwMGlvUy80UWNmNlhBWXZYeG9CSmZjZVhp?=
 =?utf-8?B?ZFRESUJDZm1NbHVGSUtpejlIem1sMFF6Ty9FZXRFTE5CVEJuemhWenRmWVRl?=
 =?utf-8?B?UFhFdTk5eXBhWTl5bVNSZDdCRTV2WVl1eUNVRUxmNkhFRkliZGhyYkxTU3lP?=
 =?utf-8?B?b3BGcG9DY0wyQkhXMFlPbW1ZOWlvcHU5ZDhSTlZubjJLakhxbTVFQVJVdURx?=
 =?utf-8?B?d2RLVFZ0eWRBS3lWdG5RaGprLzV5bWp2c1BLUE13OW04L3Y2bVdMS3I4Nmc4?=
 =?utf-8?B?NWdHRXN1U3RLc0RhV1QrbDkzY2xhUGptRXJkSkpWMVdPLzV2d25FbHMvaHVZ?=
 =?utf-8?B?ekJPVkt0N0ZWek1sRVVpZFF1OGI3Tjc5Y1BmN3h0Q1pNVkJjT1NQdUVQeis5?=
 =?utf-8?B?U1l4SHdEbzNGVWEwd01OQ3FnOTVFdG1Mc1BzSkd5ZW1BeFgwdU5MRThZVjgw?=
 =?utf-8?B?TGJBc2xCRDBlVVlLaWtvWnFwWnNsUDRuSE1aOFdBaytDUEkwWXl2UGgzOTJ1?=
 =?utf-8?B?TTkwVmQ2Nzk4UlBOUHpiTkdxTFdGSmlGVFZVU09XZk5abXIvQlM0NGtIdFhj?=
 =?utf-8?B?aGFaa3FUZzRmT2dMSS9sdEgwYzNQY3d2N1g4UkU3SVpqSmw2OWNOVnpKV2Va?=
 =?utf-8?B?SzMxVmFrYnRCWGI5eTlBcC9UKytLVDBBS3k3NCtLeHRQQUhSdGgvL0NDbTgr?=
 =?utf-8?B?UEY2MEc3ODZxR1FOZnJhL1ZrODYrTmNHUnJYdHkvOEFXNTRSWUdCb21BekRX?=
 =?utf-8?B?VmE1bnNJL0d4RlZuMEpnOGpmVUFZQmkwWXFVWXRlNlZxNjFkQ29FeDdLZjVX?=
 =?utf-8?B?L3VHS0ZiVTBFQUNsZDFTTjJ4YUpjWjBBRDg2TlRiWW9DOHgrUWR3U3Jnc3hJ?=
 =?utf-8?B?S2xKVDk0SW8wMTg3STE2SkdOZy92VmFnMTBZNGN1d3c5UmRjYS9SRmU2dStY?=
 =?utf-8?B?dHBPODdVZXpQb0lLWjM1bDR0V2hzeVd4dmRpVzQvRlZnRjJLS1p0QVZaMUpV?=
 =?utf-8?B?WVRTekRGQkFaVVhLOHJJeVNRV2pRNVhyNW51czFuMDBYaGY0VUJlY2ZSRjdX?=
 =?utf-8?B?Zk50aG01b21XVGtZT0VSKzNKWk1IRk1UR2kxVlRmMU12MEM2QURLV2t6QzBK?=
 =?utf-8?B?UEVMUk5DVlphM1R2dnFYaFQyRVUzRVNJSk4zajhkV3BVQ2tBWFEwaDdZMmFO?=
 =?utf-8?B?MENEcHBOL2ozM21kKzl6TlJsdnVBNEx6c1h5bHdqclFLdDd3SEsySTYvaW5J?=
 =?utf-8?B?R3hsa0E3NUQwMWJhS1FrTFN5N3YwNkxIN3BJeTFBeUNXeURKTjBFc2R4WDFa?=
 =?utf-8?B?ZGtVdWZoODdwdkhmaDZ5VWNUQlFUbEtab1IwdGhuTHYvS3AxZ1hmcnhwQkZK?=
 =?utf-8?B?TWpTNy9zYkhrY1hoam5mZUdYRGFDVmZCU2E3bHNJUjRvTDBNYVB0KzZrbFpq?=
 =?utf-8?B?bjFoNk1xV2d4WDlqdnhCaTFoeGRlelZrWVdvNGNqUzkyeFNOQ21kOHdVWnlN?=
 =?utf-8?B?K1Y0aDFIL3dUaGNIbDBVd1FxdExzYkRhOEJBc3JmTWppcmovZjlwalFKQVVa?=
 =?utf-8?B?M1JWWEpPNHhGbnBDaWdOT0VkUXcvc2FnYlhzeTRDbUd0aXNKbzRKL2RoQUR1?=
 =?utf-8?B?L2lReUpyN2ZXL0E3RldFWnl3WjhTeFVJOVpVU1dtV0txZHRmVVBhb0lGckF0?=
 =?utf-8?Q?Nr0Y7H/Va3pgiUY3yw7/6Q5txT0xo1OYWMsPCaYrrcVWE?=
X-MS-Exchange-AntiSpam-MessageData-1: xsnSYKn3JFD6Lw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c076715-b7b9-429c-5846-08df4f835ab7
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:16:09.2806
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +wXSdQ715LBzfIj3EwisfnhjhwH+7e7MOhX3pNFdMdvsoLTZjuVHJKqqzj8vKTx8j1jQeTdBfBrj01kD9mCTxw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY3PR12MB9606

From: John Hubbard <jhubbard@nvidia.com>

Move the check for retained logs that the GSP never wrote to into a
helper, so that it stays in one place when buffers are added.

No functional change.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/logbuffer.rs | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/nova-core/gsp/logbuffer.rs b/drivers/gpu/nova-core/gsp/logbuffer.rs
index 4aba4919d110..124e6aee2c63 100644
--- a/drivers/gpu/nova-core/gsp/logbuffer.rs
+++ b/drivers/gpu/nova-core/gsp/logbuffer.rs
@@ -161,7 +161,7 @@ fn retain(&self) -> Result {
             logrm: self.logrm.snapshot()?,
         };
 
-        if logs.loginit.is_empty() && logs.logintr.is_empty() && logs.logrm.is_empty() {
+        if logs.is_empty() {
             return Ok(());
         }
 
@@ -207,6 +207,20 @@ struct RetainedLogBuffers {
     logrm: VVec<u8>,
 }
 
+impl RetainedLogBuffers {
+    /// Returns `true` if the GSP never wrote to any of the buffers.
+    fn is_empty(&self) -> bool {
+        let Self {
+            name: _,
+            loginit,
+            logintr,
+            logrm,
+        } = self;
+
+        loginit.is_empty() && logintr.is_empty() && logrm.is_empty()
+    }
+}
+
 /// Copies of the log buffers of all GPUs that are no longer bound.
 pub(crate) struct RetainedLogs(KVec<Pin<KBox<debugfs::Scope<RetainedLogBuffers>>>>);
 

-- 
2.56.1

