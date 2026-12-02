Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796213291;
	b=CAVH69ID7Zn5j4KNbc1FJKCUvXw2aZW/bqWGB4wCu5IascrCKgNADZMGkWqT+UUCzk5n
	 b3OK3pHE7Oh6LVBHdwoN9f2oHs2kpc/JGsn87cGv9FG0oGHk0W77BarnHrYkM4HjFgm4W
	 yWyXKhEaDThHMGRz2V0XJxOk+X6EkKwZ7GJC/xiv5MO4+1Lh9OGmVO2iTEO7ZVH/DEbFh
	 4bEY9WZGZ1Oruk+L513nnBqeTSHuj3aiiu7ukUn/s1RtXZgdGcMv9/rUHd8rwOZIWn47N
	 gmZ0DcEsFEcI3Vq53h/A68ydVRiNIZZEdXpoxpA7GJUFBX/ZnR3hUI/hbjTD/DrP77g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213291;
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
	bh=jXunRUB8QXncwG19HP9Cii0G/ocJ0lyr9bMM9oH3cRI=;
	b=sOHYr1Nf9VZDUnuEINwzN78cVQ8paijtLRvBHW4kuQ+i5W3v+wGez6B1pOsj9P9hcgkX
	 nnLt8Nbz30LJow1tBJDhFF5mDrESTsTQ9FVTtE2cF6/krE3PvIQR9DwtIIYuhlL/jYweh
	 mtTUZOG50gWtlZW4FVLzaM29UvqwmrH2QTQj4tVcPve2vmH/vkhzUYmIkVpEWVbKchBkr
	 HIVeAzU4cOva7twr8/N2DM5oNYGVN4JS0QzqfvTQnbVjzS89GceNELHPQAgH64k7G2fRc
	 Lq0nTjT+kSuMx8pppiOLhRtjwh4dp5LBnfSa2bOLp/RQmSy5pfu3SRYcOwZu5oV0oyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GomSXyZA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.21
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012021.outbound.protection.outlook.com [40.107.209.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20390606A684
	for <nova-gpu@lists.linux.dev>; Wed,  2 Dec 2026 12:08:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20390606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GomSXyZA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=si0po0RRNKBloGu7VF1zA3/jwoQngTqkDy73nEanepsMSN0MDwNeu/Jf6VC+zl9G9Wp+xUWpGPl8kqLRpO95XNyhXpPlSC0HJl6x6omUCOAHA51/C0nSqbTPElHrhQF5qIj44CfAsTBzKCdDi76HKwcZbDDjtAPt5AzlZIlWM5uStBIIn3vqSjLahCE3aekiCOQ51ygYNI8qs3ZEGFPGXb6G/dz7lW+tWoznSnmPa0hOwXpAFJtwrFYS53/k5vEObXApDusN9wZXs3V7J33SADpuCHJD3YBZ/iKaQKQ7/Bzv2E7Al4uTqR0RI6qC9NjQoDUA8G3zTYH6Qv0xfhm8tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jXunRUB8QXncwG19HP9Cii0G/ocJ0lyr9bMM9oH3cRI=;
 b=HuGPqlI6Jx9awtFqVvrR5vFi0lBF1KqrTx66bohPse2MARrm9ArKD3LgJ1xo6bdA0i6f1uENZGI3/42O8rK3F7YhIrvQEPFoBAZxEy+iLTJ6NYNfEccoijiUAfHMdY0jdsYsUQdMOYv3YE26hoekadSL6Hq7Z2AE7IA40W5OssT2DQlEuxDGX3Hb82WLtXLoQ6V9ABeqoceQVbLjMdxsoAw8mJU20LZ4hdh5C3oIyziPnQ49Ci6jYMspch1blTlkPnrLcMLQ7L4DVGNN1mTUu5NgF5cYmYaQ87C6ozczTCVBVbSAXt4rgaN+ZEwD0r+rVk2BVEQYnEwCRkUSct9aBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jXunRUB8QXncwG19HP9Cii0G/ocJ0lyr9bMM9oH3cRI=;
 b=GomSXyZAvdUB8V5uqgyf6U3jdaRt/HqS7a98MV8r6O+49AWcyckBVNch0TExdTz4YzGGIsp494ByMhUmftzyqHtakSGrU3mOKhpCKfTkl2g5lq6Z1irxRItGekjGN/j5VEI3+fZTudzvzI/eRCwBhGtTaDj0E3Xc3vnDE5FyR65LsLM3ViJpsuiHUPkMvl3+EwR8Y3jPkIocSWLQ1Mx96fiXVRYa5GvF2hj1S9PX9IuZlkGxghiQVxYMZXw/d5NC4l1tQ0E6E2CFzNBiycalX02mq7p3LG810F43p9UtZ7sDNpIMwltgFZahurF7s/aKSFfJhAShTJiBvvZUdHZY+w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 SAEPR12MB181460.namprd12.prod.outlook.com (2603:10b6:802:200::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:08:06 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 12:08:06 +0000
From: Eliot Courtney <ecourtney@nvidia.com>
Date: Wed, 02 Dec 2026 21:06:39 +0900
Subject: [PATCH v2 7/7] gpu: nova-core: gsp: add the load-and-execute event
 dispatcher
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-falcon-v2-7-33ed73a20796@nvidia.com>
References: <20261202-falcon-v2-0-33ed73a20796@nvidia.com>
In-Reply-To: <20261202-falcon-v2-0-33ed73a20796@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Alexandre Courbot <acourbot@nvidia.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Zhi Wang <zhiw@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Eliot Courtney <ecourtney@nvidia.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: JK0P305CA0025.IDNP305.PROD.OUTLOOK.COM
 (2603:1096:180:d::23) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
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
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|SAEPR12MB181460:EE_
X-MS-Office365-Filtering-Correlation-Id: e714ae22-1a32-4e11-09a3-08df506cec60
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|376014|366016|23010399003|1800799024|261102123227099003|10067099003|56012099006|11063799006|261021121427099003|261009223027099003|261009221227099003|261022105027099003|261028144727099003|261021123027099003|261026140227099003|18002099003|22082099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	O6W/qX6qDxIFQRj/+cs3ZAJ1T1zDQNZ6lYS+GhnXP66Xyjz8SrYikGSNTKw51G6PPkIj+W8psKJ1xE08yS0W7Oz1ZU2dcPgjyZL4bCX6P1DgGEtYxM+g1gQQgfJxxzWcdNHVu8Q9Hv/gusZRnnhU3KsBaL11XIgFvk4ZKUoZ0lnDRRcn+whkTqEBIqH6qCvfo55lvkzHugg7dctavpwARRp2bCxHkzwZnib3jDsg7MKVb9EdYYFCbuderIJhQmHOIW9mhr+phRdPonhhptZ4ZdJpGU2DNB0iyxtpHZWFpSSrcMqv1BXI/FI8PO2t+LyG98NFwm8997Fp1QbQZoHWy4ojFpDI2SJeUpAIAfsmiIUuekNRmGttOmaH/wQ+cFTYD0CYzlqbbmTFztXc1GFEQv34eXWubKQRoETSkgTLJ2NDAfqjITLX4sg8Ppiw/Y20TbJvHS1l6pI7ZCkOtlPof7xECAHulyfvLBxgczas49bEGUn6LRE2EqRrNk4EvkTS6QJXIOOKR2X32+XTcP9UbcVOzYIH52h8VibE+TquyMA2mLgsDcbH6M+YFN4H6FqhmqCoCh/muj7kdWDUObxiy3+62TKfcG4Bb5caqOSjcr/a957SsguF9tJ975Spw67WTLTxS2pSeEFBC/tEU+g+YbbnS8AZkaZ3WO+QriUmh5M=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR12MB6413.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(376014)(366016)(23010399003)(1800799024)(261102123227099003)(10067099003)(56012099006)(11063799006)(261021121427099003)(261009223027099003)(261009221227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261026140227099003)(18002099003)(22082099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OWI4eXdyREFsaVpxODVKbFJ6MVExN3poRWdxMGRVZThpR2hQcHpZWVIxT2Ew?=
 =?utf-8?B?ZmMyd3d5Nkt2cENLMWpRbXk5enhkMHVIQkU5akpGUGdud1cwWmZWNXZnaE9i?=
 =?utf-8?B?N1FzeEdFM2pMSjRYWFp3OHN6bHdsYkNxc25QQ2hRU0Q4WkI4bVJGcytFZldr?=
 =?utf-8?B?QzlhOVhjMkpXL0tqeXZwUzJITVpUZzJZSFQ4TXlzMmd0YWx4TCt0OFBSd1NT?=
 =?utf-8?B?SXlSUnpPeE9DVE1TelBqcXZQUnRGemd1U1dkbmRMN0dkc003YmliclBRQitX?=
 =?utf-8?B?dDNrL3JUT1VsU1ZpMzR2QU1mSE1qTkFqSmp2dDdnL2dKY0ZoVUwzSnlOU2FF?=
 =?utf-8?B?WnhoMXhNNkVsWUhobFlqVlg4VzdJbGtGaXZoc2NpWmJ3eTFYY0hPSzkxTHht?=
 =?utf-8?B?d2YyRG1SVGltdG9EUGVKSkVKQVJtUnlIVVI2d2NQbkwxdkRmZjhTN0J3WFh1?=
 =?utf-8?B?RnBPSFhpblBDTzFIbHFOcXE4TFJPa0xlYmZSOEViTFBxRWRiSVlsQ0dVUGxV?=
 =?utf-8?B?S2tzTWJraHV6TUVXSFRRUStpTEhvREtzMmlHajl6dHBEV2RVUnJiR3BvWUND?=
 =?utf-8?B?RklOUEpIOStlMXc1VFhIM1F2Ny9GRjQycW1kVTRYVHVHdWgzeU1HV3ROTUph?=
 =?utf-8?B?Qk9sN0pZMkdaeCtiS1ljVnRrTm9oR0xVd0N4blMwU3hpOVR4dHZHZWtwZW5I?=
 =?utf-8?B?S21kY3dESHE0WHlwM0FHN0xzREtxSHduMTJxall4VEpHdGs4YWR0TTM1bXlZ?=
 =?utf-8?B?dWdsbkNuWloyNkdTVXlJVmw5WmNOMVZsNmpKeC9xY243NmdjbkdnODZlc0g2?=
 =?utf-8?B?M2hPNlBzSi9NRHFralAxcmt5aVdHRXhUR1Y0S2xvdkRBc0lGWWhrVXlMMm9a?=
 =?utf-8?B?VEp1T1IvUVJpWmNSeDBkeWtOdytXaWlsNHU5M01kdUR3a0czcnArRUI1Q1l5?=
 =?utf-8?B?YUlISVpndHM4Q0pmbmFPWnZvQ0xDKzd5Z1VKblRCMzVzYnIrVEgvMmxTcVVp?=
 =?utf-8?B?LzAvai91b1pVRklnSVoyOUNJczFTaWd2bENwNG5BaHVST0U5QThCb0ZWOXQv?=
 =?utf-8?B?a295ZFM2MHVQYmtYMWt0V2JQOXRyTnBYVC9Bd3oyM1JHTjhiRStoUFg2YkF4?=
 =?utf-8?B?KzZpQmRKR2FmOS9vcFNNbkF5ZXlYd2NMckFoTHZxRTY5T3hjUnJSY3JoYlhY?=
 =?utf-8?B?cG9vc3c5WVVnRE10MGViRkw0N0x0TlRRWGFTb1Y1QXViR01pM2tOekQ2VEp6?=
 =?utf-8?B?djVGeGE5ejJnVllJdmtMYkZpNEdZRXhtZ0tFakhmc2F4K3VFZVUvd1A2TXpL?=
 =?utf-8?B?K1FEUEJBSzZMYS9TQUJHb3g1Tmtsb0lKa2g2YUpvbDlPTWhYQkdwR0M2RjEz?=
 =?utf-8?B?TWIrQis1Nk1OOW5Bek4raDNxZHBISDkwU21CWThzZ3RMd21WakJBbmdtaFpJ?=
 =?utf-8?B?TkdDYkRSMXduVWFzTmdvWXcrZVNOTXJYVVhvZmpOK2xMSkEvbjJ4TmQvOFB3?=
 =?utf-8?B?eWVYV0crWkxlZDdkVUJzdFI4OC9rSzMxNlNkMWZFb3pTM29vdFpFbFdYcWdQ?=
 =?utf-8?B?ak5mRkdwL0ZiZHpzMmxDcWpRSWd0U29rL1owQUpVTmR4Y2Yxa1lGbytBc3Bh?=
 =?utf-8?B?aytLS1d5VHJxQkZ2bGkzYnc2cGFINnBJMW5lMGtkdUM2a1RTN2s4RTUwNnU3?=
 =?utf-8?B?VHBLYndNcjhPcHBqeFVFYU9GSTFZSmNQK3NSWXpYRklSQ0N5WCsrY005bXc0?=
 =?utf-8?B?ZWcwblA3YmtqdUJTdlV2a1dRT0tuSU9Nbnljc1dOeHdpT1BWTS9CQTI3K0Ru?=
 =?utf-8?B?REduVFd0ZTB1V3J2MTc0aW1DR0xYKzVld0xJRXFPR0FrS1VUY2I1cXUxZWhX?=
 =?utf-8?B?NjFBYmlVQS9ybFVNQS9jZ0paQzFTakFjU1Bva250OG93ajNza1lzT0ZYR1BD?=
 =?utf-8?B?bFZ6a0gvQWdpZWtPQm9SOUhMeHdFU1RVblc4WGFCcE1veWd2N0VpbFgwVElr?=
 =?utf-8?B?MiszSGZINnFzT0RGTVNjcUtCYWM4bHp1aFpjNFpWakZUTDczZEpmWUpWMEhl?=
 =?utf-8?B?OGxEZmxkYmV3UlNUS042UjhTa1Y4MFpZWFd5bEY0S2lEY3ZraWtXSTRWM0NU?=
 =?utf-8?B?eC9UbGJ1V1RNdGVoMUxZbzBiMHdhZDlVaC96QUl3eUpZTlBNaE8vR1dNQjJw?=
 =?utf-8?B?bFVJWDl5Yll4QXNwbFR4WmlxeEdnWGJMa0lCdXFtUGVyMEU3MFpucnhXQ1Bq?=
 =?utf-8?B?YWVkaUZrcE5QN3NuZDVwWEJ0WHBOdWJNeFVHMDQzdGFoN2NEaDg4TEdENVFQ?=
 =?utf-8?B?TTNCanZySzd6STc2SlFYNkQybXZMRnRRRHlWdnovSjFFWHp5M3VMQlZZOWtl?=
 =?utf-8?Q?CEDD6njTVt3O+/dgWmU+VfxGaSif+4bpx6ws6+AmcT9j6?=
X-MS-Exchange-AntiSpam-MessageData-1: iJKOrwVkV5wxaw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e714ae22-1a32-4e11-09a3-08df506cec60
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:08:06.3745
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RL8Z4DWQArkmDhaicyQPOYjyG/aLf+ky8foZ15UlRQoaoGQJ5yD6njWaTZHdtyLWwOc5l1Tvb8Xwa4q8gysy2g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAEPR12MB181460

From: John Hubbard <jhubbard@nvidia.com>

The two load-and-execute events of the r000 boot protocol arrive as GMC
events, and the command ID of a GMC event names its kind. Nova-core has
a handler for each of the two events, and no code that selects the
handler from the command ID.

Add a dispatcher that selects the handler from the command ID of a GMC
event, decodes the payload of the event into the parameters of that
handler, and rejects an event with any other command ID.

Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: John Hubbard <jhubbard@nvidia.com>
[ecourtney: check MAILBOX0 and call `resume_gsp_rm()` here, for both events]
[ecourtney: return EIO without resuming if MAILBOX0 != FLCN_OK]
[ecourtney: move to `GspBootContext::handle_load_exec_event()`]
[ecourtney: drop `bootloader` param, loaded in handler]
Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/gsp/load_exec.rs | 93 ++++++++++++++++++++++++++++++++--
 1 file changed, 90 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/load_exec.rs b/drivers/gpu/nova-core/gsp/load_exec.rs
index 1eab4c00e4d3..a32b13c361ad 100644
--- a/drivers/gpu/nova-core/gsp/load_exec.rs
+++ b/drivers/gpu/nova-core/gsp/load_exec.rs
@@ -40,7 +40,11 @@
         GenericBootloader, //
     },
     gsp::{
-        cmdq::gmc::MessageFromGsp,
+        cmdq::gmc::{
+            GmcMessage,
+            MessageFromGsp, //
+        },
+        fw::GmcCommandId,
         GspBootContext, //
     },
     sbuffer::SBufferIter, //
@@ -49,6 +53,9 @@
 /// DMEM virtual address value that means "no virtual address assigned".
 const FLCN_DMEM_VA_INVALID: u32 = 0xffff_ffff;
 
+/// `MAILBOX0` value that means a falcon binary succeeded.
+const FLCN_OK: u32 = 0x00;
+
 /// `MAILBOX0` value that means that a falcon binary has not started.
 ///
 /// A binary that reports its status through `MAILBOX0` replaces it.
@@ -113,6 +120,88 @@ pub(super) fn resume_gsp_rm(
 }
 
 impl GspBootContext<'_, '_> {
+    /// Runs the handler of the load-and-execute event `event`.
+    ///
+    /// The command ID of `event` selects the handler, and the payload of `event`
+    /// holds the parameters of that handler. Each handler is followed by
+    /// [`resume_gsp_rm`], which receives `libos_dma_address` and
+    /// `bootloader_app_version`.
+    ///
+    /// # Errors
+    ///
+    /// - `EINVAL` if the command ID of `event` is not that of a load-and-execute
+    ///   event, or if the payload of `event` is shorter than the parameters of
+    ///   the handler.
+    /// - `EIO` if the binary did not start or reported a non-zero status in
+    ///   `MAILBOX0`.
+    ///
+    /// Errors from the handlers and from the resume of GSP-RM are propagated
+    /// as-is.
+    #[expect(dead_code)]
+    pub(super) fn handle_load_exec_event(
+        &self,
+        libos_dma_address: DmaAddress,
+        bootloader_app_version: u32,
+        event: &GmcMessage<'_>,
+    ) -> Result {
+        let dev = self.dev();
+        let command = event.header().command();
+        let (slice_1, slice_2) = event.payload();
+        let mut payload = SBufferIter::new_reader([slice_1, slice_2]);
+
+        let (id, result) = match command.id() {
+            Ok(id @ GmcCommandId::ExecGenericBootloader) => (
+                id,
+                GenericBootloaderParams::read(&mut payload)
+                    .and_then(|params| self.handle_generic_bootloader(&params)),
+            ),
+            Ok(id @ GmcCommandId::ExecHsBinary) => (
+                id,
+                HsBinaryParams::read(&mut payload)
+                    .and_then(|params| self.handle_hs_binary(&params)),
+            ),
+            _ => {
+                dev_err!(dev, "Not a load-and-execute event: {:?}\n", command);
+                return Err(EINVAL);
+            }
+        };
+
+        result
+            .and_then(|mbox0| match mbox0 {
+                FLCN_OK => {
+                    dev_dbg!(dev, "Binary of load-and-execute event {:?} succeeded\n", id);
+
+                    resume_gsp_rm(
+                        dev,
+                        self.gsp_falcon,
+                        self.sec2_falcon,
+                        libos_dma_address,
+                        bootloader_app_version,
+                    )
+                }
+                FLCN_ERR_BINARY_NOT_STARTED => {
+                    dev_err!(
+                        dev,
+                        "Binary of load-and-execute event {:?} did not start\n",
+                        id
+                    );
+                    Err(EIO)
+                }
+                err => {
+                    dev_err!(
+                        dev,
+                        "Binary of load-and-execute event {:?} failed with error {:#x}\n",
+                        id,
+                        err
+                    );
+                    Err(EIO)
+                }
+            })
+            .inspect_err(|e| {
+                dev_err!(dev, "Load-and-execute event {:?} failed: {:?}\n", id, e);
+            })
+    }
+
     /// Waits until GSP-RM has suspended the RISC-V core, and then resets the GSP
     /// falcon.
     fn reset_gsp_falcon_after_suspend(&self) -> Result {
@@ -157,7 +246,6 @@ fn reset_gsp_falcon_after_suspend(&self) -> Result {
     ///
     /// Errors from the reset of the GSP falcon and the DMA transfers are
     /// propagated as-is.
-    #[expect(dead_code)]
     fn handle_hs_binary(&self, params: &HsBinaryParams) -> Result<u32> {
         let dev = self.dev();
         let gsp_falcon = self.gsp_falcon;
@@ -210,7 +298,6 @@ fn handle_hs_binary(&self, params: &HsBinaryParams) -> Result<u32> {
     ///
     /// Errors from loading the bootloader, the reset of the GSP falcon, and the
     /// run of the bootloader are propagated as-is.
-    #[expect(dead_code)]
     fn handle_generic_bootloader(&self, params: &GenericBootloaderParams) -> Result<u32> {
         /// Expected size of the descriptor, in bytes.
         const DMEM_DESC_SIZE: u32 = cv!(size_of::<BootloaderDmemDescV2>());

-- 
2.56.1

