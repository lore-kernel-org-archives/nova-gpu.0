Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796650678;
	b=olEFGAwM/kH5UZoeHv/SiQ6IlUu2OGJeedimPg75j1IDF1AQJl7rqoHngo9pG5vgvpON
	 CtoiDSxYEFGOnjKzLjJ6rptxKTlPRqeO8OdobBqJwPvgTeYDJWuZylNbbHMjlLer5JPXP
	 vSCirDQqjZJRm+GauFHHJgq7KcWdOpbFyDWFVgyhuDUv67qmZu77SQGPVwsk1VHu8Pdp7
	 u0cCHk1KDosEcr+zF5QmaIuQoAqc6TDgm8i9aXg5bLp8JbePkIEB8aqF0c/TVrYPfEYh3
	 4ULuGamVYII/XNpq4ZQElbWF0fj7atKcLgOVPJwYwW8i3UbAVN4ed5N11BwHMFa9veA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650678;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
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
	bh=42waLCYcH31p3nK2TXqGhocVWDg3Rmv8eKGwsUr8WlM=;
	b=glTn/3hFxw1SUOqATr38z5t3W9rY52ZAOHkz4q6eYO8B0lgmqyqe0RaAQvJt19g2+Wol
	 45ObhjU5l8/a1N8Pg0Fn7yb2kvAAKUo/xPjW1ZYDChI7L9/73FH8NP8/TtjQSM0SYraFZ
	 dEqahaE9gzW/EDMygnqIYkEXkLqqJqqaP9Tz3jUFjMAJJABFgJAQ0JHlEwFHo4y/Gf3D4
	 HSXeFv3XIdHu+lDnwjTGp1ITnaaCPNASTDZsQWa/lLCjpLvHJioeJ5glmqNbT8FrtFjg1
	 +RjrUvEH5QhQ0AkydQmoyAJfehHDYUVSaDNM3ZNw38A12ZFiQjrSNAyYgJFxzXcpgBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=A6YrebXA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.53
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010053.outbound.protection.outlook.com [52.101.85.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4EB3606A324
	for <nova-gpu@lists.linux.dev>; Mon,  7 Dec 2026 13:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4EB3606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=A6YrebXA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nB0lmGRGT4Ai1JbB1wvN0VgAXzsWpo+BkuoRROG7L9DDrcoiczwXL01eB1IBrCuVgqMmkQs8g9saJAN+m7JvbpqS3TNZcVzg76o+q9TpniWazHNgndwV9WY8TUIH0NOuRwBDAnch+FL3XSDuc+KWoxkLcoscJHP+KfEfwBAGzeS/xo9xV+twMbVWC1nDcBTW89cN3RMuR6bE1kPLSUOzz5xL93JTu2krYJWL4l/jsGWL36rP2XOA0G9nWwxPyePqcyN0PoR/KhRu9F9RE82I0rqWqflNAR9OLIC9Ie8XxJ26hfBIc4VeD9x+8AgYyNnbNY2CCx1t/aqJIGsAAVzLNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=42waLCYcH31p3nK2TXqGhocVWDg3Rmv8eKGwsUr8WlM=;
 b=HZqBVnfyo7EgictC6vVivE2Jn2OvzwpU7yIpU1nWAAaLPpXn3uM+qzxuwWq2drff93ixbaZ1PodvnhPthyvUENprAdm2HaAh6wr3pqlOI9c4x6FGz2ddyK9SuXriz62/ipnyu+h9WHp0v3PcfojGvTZbS7/srYzBh0qfuGvFRiruBQh7s3mMuipx2cLoZqfXrl6PNoTJTKrnXkpJWid7q4HR9raikmuT/grLVkYaFFX3qkrB9S0dMrIrA3yDzIGGK4Ga5Qtfx4kU9fQz7UeswpXtF5MwMxO68IYsoD/hLVBC8jqD4FLmAMSLO9EJiEV5z44bB0QVRnx+o77hmeNsnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=42waLCYcH31p3nK2TXqGhocVWDg3Rmv8eKGwsUr8WlM=;
 b=A6YrebXA/0p7739ULa2xxwZNQL27tSJdPfqN4zMFrbVdEDt1ZsYvD4JIuPLvrVYOMlMJtABPJ/m0ixOjj1R3p5jhAzU0GGIqEeg/l+b1dh52cCaClkEEx0JxgUBMTfRf9VDLV9Nfp4ObQQqRacZGysmLDMP3od988l3MR48tses9ro8BzepAM968YWqz4WAqWC46BdNuaS/8+XkuXWEjwEOg4wiM4NZQgQvOt22krOfp4IiqFp376MdlqXQj6/uTIMeAFNVR7j26FZdhDiOkOH9dlrwVwcOtEMvR45DhckJRB6eHGv+78uOkKU0b02lO/yRC+J4IC2M0rETtd3LDsQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 DSVPR12MB999174.namprd12.prod.outlook.com (2603:10b6:8:389::5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 13:37:53 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:37:53 +0000
From: Eliot Courtney <ecourtney@nvidia.com>
Date: Mon, 07 Dec 2026 22:33:11 +0900
Subject: [PATCH] gpu: nova-core: gsp: cmdq: check that MCTP message fits in
 the read area
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-cmdq-fix-v1-1-31a2e012c97b@nvidia.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNz3eTclELdtMwK3TTj1BRLi0TzFAMjYyWg8oKiVKAw2KjoWAi/uDQ
 pKzW5BKRfqbYWAKHZDnRsAAAA
X-Change-ID: 20261207-cmdq-fix-f3ed98a7d023
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Alexandre Courbot <acourbot@nvidia.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Eliot Courtney <ecourtney@nvidia.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: JK2P305CA0012.IDNP305.PROD.OUTLOOK.COM
 (2603:1096:180:12::17) To DS0PR12MB6413.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|DSVPR12MB999174:EE_
X-MS-Office365-Filtering-Correlation-Id: e35430fd-74a2-4164-8ff2-08df54674aee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|10070799003|23010399003|10067099003|56012099006|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	DqWMTyqpz1QUNUyATCHdru3H7V9ICu9jgYYD+BfCVqshMvlXw2wXtdKGdtaFiMKm2umGIzwQRu5jClH/6TKFyzJbLYC+NhmkZ1sAMkQpV2y6ByeJyJ0fQ2Th1mP0m5t9rNfUTc8YlGT1PsEcgNI0eSE4xl4BziAQY921xrtFhtudCNRKCs7ELQ0+YkB2E54pTOzaUZ+FrzPyB3Jh+XAsEvKVf/Ya3GA3KvMKu+LCN5PSAY4RRwteh3WhnQtdG61j9V3Bnn9DaSVMjh+dOtHUZmfDXgaHMoJiJTCmerQSidiUymC7x7Vee/rDS+OlmDM/00QMxhA8LunzNbAfm/40OdMM2QEAItRHxpK0tFSU5DgUBUrmftx2YirqBlWMpQDPZtEWcBW/N1r9CTHboOTOTcZksEBPz1oWN9MuZ3JrfHySFarcRER47j8+Dmsve3ErVawtbWhvgRolGTm7eu8KoSJbVRDmoCDQVG9g7kWeGNpgjfNu8c/anYecOItzSBy/ediU65PhRQmgUv9JROlZ2pQKWQchbkZRIeiriESP+T6OOeLuCGxsOxHoqCtWs9GUlCfgYaxCZsCIY3C0oNcdXD1qVCFNdWhvO3HfHkIj/BMIh84NaIevxIKieU5z4Gi8tVN4bgMGx7CyHOciJI3fR8YMJXW0EbXBzQsq//6kpxs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR12MB6413.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(10070799003)(23010399003)(10067099003)(56012099006)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?enE2dzdGeWFwVmVGRlVpTmlzQlN5aEdIbUFoU1JYbGV1SWRRd1hZQjExaHF0?=
 =?utf-8?B?eUlQRFc3WUxWdHVXUC91cjNJZFdTUTd0NTVKSWtmOTE5cUF4S1BPTldtdm56?=
 =?utf-8?B?NTdOeXlmenZxSi9TNWlQTW9MeU9hT1RUQ1pyZHFOaW14Z1RHVEVRNElQTW96?=
 =?utf-8?B?RTBGcmo1amxOdEdJYkZ0aWIxbklBNHVua2FKUUd5aHBjaDg5UkRUeDhFcW5Z?=
 =?utf-8?B?ZGFFS3V5dHNCV3I2UkpiKys1b0FBcjNaVEF0cjZEWVpjOXNoamNLbXEwbTNW?=
 =?utf-8?B?Q3JlRFkxMHoyY1VVL1F3bkxiWVFYcUg5dldGTXZ2ZCtRTEZ3SHFNWFAxM3Bx?=
 =?utf-8?B?NEI3TUQ1SU5Yc002RWxySzRxV2JzT2RLWEkyNmQ4TlU4QVZaYmRrSHBtdmgv?=
 =?utf-8?B?dUdRcTNya0NEbTRGMmNxTFBIVjd5OWtab0MrOGNiYzZUL0ovK2trOTE2WEZI?=
 =?utf-8?B?Z214RXI0cCtVTENZZlpiRmlFZnZnQzd0S0ExM3pPRXRld2JJT28wMDVLSE1T?=
 =?utf-8?B?R3pJY0hHcmk1ck81ZVFza0duUjFnWnBqSjJYaVJGRkE1TWJKOElSdjgvRDdS?=
 =?utf-8?B?Mzl2ZE1Jb0hOY2FxT0ZPVkQ4UkdaRFZTYzFxZjFvVmQrUExQWVdUaENpSHZ6?=
 =?utf-8?B?QWw3OGZGSTJKY1hLWnNkdkF0czREWjRmMXFPdnpFeGdKYW5sUTdEMVBLaDg1?=
 =?utf-8?B?a1B6cWc5blA0UU41TUh2anVYWEFpWXlHTVZ1NzZqN1NNQXR4c2VFTDVuaXVw?=
 =?utf-8?B?NGdhTmRUYld5c1dKczZZTmF3eTlYQnBJTllIUFlCMnJHYzBFUHFxM2ZGT0p0?=
 =?utf-8?B?SE9SOUV6S2s3Q1BMRndOYlMzellEZE0wT25JdXlCaFd4OEZXQ2dSbGx5V0NY?=
 =?utf-8?B?SUtxeE1QT2UwQXhZdGg4bmV0Y0tnZXV2YWcrWkh0bWtnSTlmQ1NZZzdRS09J?=
 =?utf-8?B?RU5qN3o4VUx5UDM2bWZ1RGlNeFNBMEg3Tk9NSTNBdEROSzMzYnV4YzFMcGtB?=
 =?utf-8?B?VGxxRWlnWkcrcXZlOTI0TlYzdHlqOE1qZDNUT2xtRHpCWWpMeU8zTUFrRXFm?=
 =?utf-8?B?ZHdNaVFKTGdiT29Jc2pKVFA5R3pwYUpzdkpod2NZQ2YrVmZzdm5CQTFXaVF2?=
 =?utf-8?B?RUgydUpQKzcxdWowTk5EZUd1K2hDL2tuclBScEdsRTkvL3llVkhHd1E2MVVs?=
 =?utf-8?B?VU94eHlMWC9ZVUlNNCs4enlwY0RaSEI0Y2pKSFVLVlBjVjZQSU96N1dOME50?=
 =?utf-8?B?Qi93WHBwc1F4WDZGMG9IVjE0UWVXcGR2ZEY0MFJ3N1NEY1pPWDZmcnZHMTJC?=
 =?utf-8?B?Q1NBK2dYaDg2aFE1aFlrS2gxTDV4MmRNTjJDczdOQnZVMnY2MmZITTY3OUNz?=
 =?utf-8?B?M0xsbkgwbUgxaXhtWWlPZTJBMzJ1OFRZSTlaa3VUSHoxSlVkYTA3U1ptaTgw?=
 =?utf-8?B?cmhISDFUaEJyYmcrVWJQVFpPYncwSHRiWkl0UzBYTlphN3RtZTdKWCtSaGtm?=
 =?utf-8?B?YkoxR0RSZ0ZHY28zZ2pNcXZYK0RmS0VMdmd6S0l5clE0ZWFsSFBZR0ZLTTRi?=
 =?utf-8?B?akx2Y3lUY3ZXekNRSFBvU2M4K3JPYWVKSjkvYVVwYjZHYWg4MnFKcGxQKzlr?=
 =?utf-8?B?dlJBWDJzUkZMcnNZWkFCdjJVc0RBelhmUGNWRW9HMVljT0p5bzYwQyt0Visr?=
 =?utf-8?B?MEk3Uy83ZHFZTytYeFRRMG5Telg1aTVsQ1pHYzBCZXhsZVJUUDNyYWg0RlpP?=
 =?utf-8?B?dDVCcEtJM3hzV2FOYUMzTkR1Vm0vcHRURExFaUxvWERlRkFhMHVnTlcwU1Bv?=
 =?utf-8?B?TlIxUGFZTFIveW83QmVic2srSGRkUHVHS2FNVGtNc3Zia0tBQ0dzdHpCQ1Vw?=
 =?utf-8?B?TU9zL2VrUm8xNW03aWoyWlJMSU1yNmYwNDZXM0NJK2ltbjBCOHQ4dXgxaGpq?=
 =?utf-8?B?MUlhTUVIclc2NGk5YVdXUUh6QzZkZXVtTFNoZTEzaU4yaFhPS2VJSjVBS0dl?=
 =?utf-8?B?Z29QcHc5V0RjNCt1ZzVockdnd1FPM2VLRVFBQThOUFFtUGdoVzQ4OHFTMTlN?=
 =?utf-8?B?ekhNd1kwWEdxTzd0d0p0eFFTUWgxczl6SUlNMk4rbG9hVVlST3VWcmlzZmtq?=
 =?utf-8?B?ZEY3dzVEWUwzYjdSM1gxMHhKYWUrMGk2L005STJUZW1SVFlWWE9uMDIyanB5?=
 =?utf-8?B?eEhhS09QVnBpTHI3aS9PMlRZNmM3OGRueENGT2d5OGJXVTJYamVrUGVFNThj?=
 =?utf-8?B?ejhkbTFrWEQrNFkxRnBtcVVQZE9yd0ZNNjhuWE1EL2lwYXQ1ZGhTQTF4Z3Y3?=
 =?utf-8?B?ZGVDMzF6aGFIT21LM1dLNHkwTmhrbzJVSDlZVi8yMGl3eDhTSVl0RWhQYUZH?=
 =?utf-8?Q?rQ/94JLfRQG7gDjYmc/6pMf6jNBFNe5YJxCJkUqbgWOyg?=
X-MS-Exchange-AntiSpam-MessageData-1: RrsKMcIS0C6/Aw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e35430fd-74a2-4164-8ff2-08df54674aee
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:37:52.9885
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: M9d+fy6exTfkrUXReIgP8v8/eeeT5T38jfph+KBqj11RHfxafm8h2etpxq61S2xrAwdrnGyProvIx3gazEiQtQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR12MB999174

Currently, `wait_for_msg()` only checks that `header.message_len()` fits
in the read area, not `header.element_len()` (the declared MCTP payload
length). If `element_len()` is larger than the slots available to read,
`consume_element()` advances `cpu_read_ptr` past the GSP write pointer.

So, check that `header.element_len()` fits in the read area and return
`EIO` if it doesn't.

Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
---
Check that the MCTP message's declared length actually fits in the read
area from GSP. If it doesn't (something is wrong), also advancing the
read ptr past the write pointer is not good.

This is based on drm-rust-next with [1] and [2] applied.

[1]: https://lore.kernel.org/all/20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com/
[2]: https://lore.kernel.org/all/20261204-r000-followups-v1-0-17164ae87e31@nvidia.com/
---
 drivers/gpu/nova-core/gsp/cmdq.rs | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/cmdq.rs b/drivers/gpu/nova-core/gsp/cmdq.rs
index f526558d4d59..fb84f4fd8953 100644
--- a/drivers/gpu/nova-core/gsp/cmdq.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq.rs
@@ -626,6 +626,8 @@ fn wait_for_msg(&self, timeout: Delta) -> Result<GspMessage<'_>> {
         }
         .map(|(slice_1, slice_2)| (slice_1.as_flattened(), slice_2.as_flattened()))?;
 
+        let avail_bytes = slice_1.len() + slice_2.len();
+
         // Extract the `QueueElementHeader`.
         let (header, slice_1) = QueueElementHeader::ref_from_prefix(slice_1).map_err(|_| EIO)?;
 
@@ -633,14 +635,21 @@ fn wait_for_msg(&self, timeout: Delta) -> Result<GspMessage<'_>> {
             dev_err!(&self.dev, "GSP receive: bad queue element header\n");
         })?;
 
+        // Check that the declared MCTP payload length actually fits in the
+        // slots available to read. Otherwise advancing the read pointer by
+        // `header.element_count()` could move it past the GSP write pointer.
+        if header.element_len() > avail_bytes {
+            dev_err!(
+                &self.dev,
+                "GSP receive: read area ({} bytes) shorter than element ({} bytes)\n",
+                avail_bytes,
+                header.element_len(),
+            );
+            return Err(EIO);
+        }
+
         // Cut the message slices down to the length that the queue element header declares.
-        let contents =
-            trim_message_slice((slice_1, slice_2), header.message_len()).inspect_err(|_| {
-                dev_err!(
-                    &self.dev,
-                    "GSP receive: read area shorter than the message\n"
-                );
-            })?;
+        let contents = trim_message_slice((slice_1, slice_2), header.message_len())?;
 
         Ok(GspMessage { header, contents })
     }

---
base-commit: 874b607ce661dd086197c851cbb81f75fb16c4c3
change-id: 20261207-cmdq-fix-f3ed98a7d023

Best regards,
--  
Eliot Courtney <ecourtney@nvidia.com>

