Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795965095;
	b=R6jD51Ffa5b5ChWDM87efiEhjO83CR7+/tueBO3MKX+xyMSDYk1NOKXCZ5OQ+WaCHn48
	 BFD2nqH8uYdqMGjCXpXNidcE3qcUOXcIYx4V8F4chIjd4+8jFw9Zk2zvxDBXnUkM5hVGz
	 mUdgwZeKWXsY7+PGD9xqdTypYvm2zytxeui96tE35Mo2ab+mg0x87fAgG9DdmLGCCXVx4
	 YNEvMbqk/jC1U2HcuJmBIxfthUP8aVBCdddxP83fp6ZI4kOv3uvGNqDvPpKlLwbsFRjrb
	 m1KnWi5x17rF4VfB3rYSnh/5iBK5NZ3H09ma4dW6RI8wNlUw4Zr9cevlMiC4vPU2OUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795965095;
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
	bh=CYPBY5IgSgWR5IwB50eKoz+2N8TMj14uZPt9wwFOIpQ=;
	b=fHa1G5SrYS69nCHWyOl3yb42mHPn1eFz889FVQ9ND1Zeu9pHHYcinDY5eJN3xM9d1xiE
	 dqyMajgFGvIQvt+xqYmvQOYTuEsARP6ZpxXK5WraZGl4x4BBsb4lAtyxKiPvB8x81cG7l
	 r8sFRZKPzENd84jwHTC0wtrHqwz1rrp0EIehtFqNkXi6fK+xD+xzs0NtnCWiDl//hUDvP
	 AhPdInrOT+9v9/a//7vlIpFtidb+Efu6n+ShvvphtmKxui0LyFz2M6YDIihzYOuaAAg8S
	 1Zsc8xIWjw2DJUZz8iDIqWhJ1WNwbxrIFmd8i+KrQ9Hqbg5LHJzTCTc2825hrWocH9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=h0yoiBtP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.66
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010066.outbound.protection.outlook.com [52.101.61.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 490B1606A6AF
	for <nova-gpu@lists.linux.dev>; Sun, 29 Nov 2026 15:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 490B1606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=h0yoiBtP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aXMRp8Sd5pphbXWZbshQlFSjh6swfjgWdQyFv6z2DHBzkr1XNQZxjPl4dwCFqUHYw1VSz3XtLerbNeJmbHsVEdekCafRxnaGtU+Wj2IDCN0G0GmEVVZxKGiebXBIxpaFRizmxFpn2nXYLteflGw0ua/89nBbWuYIvAVkrOLTz77ZI4tUnDYMfve7Lk6RaucLObakQ35TOUE/YwRUXJd3yMP2F+65xzBfHSVmvRVa241gk/klxBk7fsViGxNgOtplnhaMpRSSf3iWfsYnRfH/ZobmpsIEZ7R9g7gd8db7FurZZXUL9HfUmKTQAo+mpszs2+8rCgT3FAOFL/oyKO5aZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CYPBY5IgSgWR5IwB50eKoz+2N8TMj14uZPt9wwFOIpQ=;
 b=aWpcTp335Hr3i2FdxhH3EOxbacXNOx9dV9llkUC6ix3xILzfo2JKOvkX6PErSZVN8fuCFD6VETvRKeAtSlkRVMUar62cyF3UtB7JRiI+Kc1EALwVEjUmJEfTumzZRQ6bKBTvvhD2+dwhkPGiMTIHKEoz200/ya3a8JXTbp6l8F22xE8+BZZM1OPK2zqiW3ujBmugDGQB9Q2fKRHnH9lkGAJtNwzk/OYrtneXFVtC5u2dYn3+vL2Dm05C9b69n2CiQa0PI5xak6BFWzn+k01YF1MNsRHZ3kRpx7ss7v2g5xYlmFenp9sGQvFvWASLkRDJgZPx21ztG/UBmBTNTz0HSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CYPBY5IgSgWR5IwB50eKoz+2N8TMj14uZPt9wwFOIpQ=;
 b=h0yoiBtPBjBWuxoCsx947puWVBxKXazIvvrNioBaA8DBlmTGChQf4Z2zCtaHADdXqhPFssgnEUYdNKbtV+WOVbNclv1URDOXV+xiK6xlbfEjUhle5MMiAy92FYhg1ISr3Bc4e1mY4rV1m6tya35ON+pgfB1KwJyK4QI7xifENtmK37kIxFKVkCIUNEgAcQaXqSuObfrnIfecLpEjSHAWNpjTCxRwyaz4QNqNZaLUuTlqmgb/tI0INSaOi0KUmWy7GQ983YVby8uJkRj2fDlvx0JF/SfjPVmnTCYf8w0bFboUqJRDhQMdsF55N0l3eoE5lIwB9Qw6XhFCMslIS4rAKA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by IA3PR12MB524589.namprd12.prod.outlook.com (2603:10b6:208:705::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 15:11:29 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Sun, 29 Nov 2026
 15:11:29 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 30 Nov 2026 00:11:06 +0900
Subject: [PATCH v2 07/11] gpu: nova-core: gsp: logbuffer: add
 RetainedLogBuffers::is_empty()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-nova-r000-staging-v2-7-afd079026a61@nvidia.com>
References: <20261130-nova-r000-staging-v2-0-afd079026a61@nvidia.com>
In-Reply-To: <20261130-nova-r000-staging-v2-0-afd079026a61@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY4PR01CA0083.jpnprd01.prod.outlook.com
 (2603:1096:405:36c::13) To MW4PR12MB6873.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|IA3PR12MB524589:EE_
X-MS-Office365-Filtering-Correlation-Id: 55061ae3-f00b-4930-1570-08df4e2b0b9f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|10070799003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	7w6EhHITp/YcEanhEHu4AXXxq/pv3SwQkoVj6zalDnSuR/VbcP8RDbxLHa0xjAV8ZKR1W4Wt9ILIrstOzK2wJSwxDW4ZgA66HtVzJnplsJR3NR2CvbE5pZ7mYcR0WYYdN2xa3f9lhqnY5AGpRuFdMDwxbpXst+jH6OBY1VoVYPUgr6SltcBMDKagYHEbTXBGdJv/+Tc9DzBjZDzhzsJ6bvmkqm24s6SYP4GlT7UsOcczA0uogYHfog5C9ux5ye7/e89wxuwVuOrrtzLMx2y1ryNbBhAupuFFZMQL7nXPtkoFTCFjGk1FY8V7+RrXAJzJQgZAx3lzdQQtyojmDyROmnUeY2KWPeWvPmgHcvUi6oIsXMzT5ctTnIP08JVUJjqWKQ0ujVy4ZIrIl9uN7MJ+AUPFKhHVDRd9drh9ueokfEKh0gB7z+ocxaiksKC1a0pAH+LlyBJsBsZUnzE2IGw0OaywGNzYxkrTJ++QxB7VoDTt8p/zWjxtGUWzSnQoCGJbmJWIPCaeGXRCcyjRnhozobrCZbllEtFN01vyb/IjHXgwgnvk5UQJrzK6tsV1QGc9hSgNHBlNMPaXB27G0lOzqmRDSyClQZBySpIJqkr2slkf90IM5haUB9l49tUSdYuXXIL1RIuZYrXPrvFMwIzwuV5GbmoCMk8Z7qpfjynCCTM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(10070799003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?R2tRbmRlNnhUbEVJWDMzRUdKbVBvSUJjeFpOVXdOZTlBZ2dBbmloTVBqczVp?=
 =?utf-8?B?bmhvd2o1eGpRbEJCeFNyZ2Q1d2FKQmZmZDhmRzNZSEo1VVV2dHFzb08vc0Zv?=
 =?utf-8?B?K0pSMlBya1dyMWpCLzR3eUtIOThjZHJFZUdIUTRWQWlhTzRFUUV2aWdDWXdt?=
 =?utf-8?B?MG05TExQQkgxclJRdU43MkdZWU5yT1VYdlB2SGd5eXpzdVY5ZHR0VEZDZkNW?=
 =?utf-8?B?STE1RHdIS2R1VjljbUJad0p4eFk4M2svSzhhMmx3SmFzUkVjUFpNSVVscUFv?=
 =?utf-8?B?TnhNcFFwNzFuU1V0OFF6RlVZRzRjeEs1eGd0Mk43aXZ6MnZOUFJlRzVhditp?=
 =?utf-8?B?cjRRTlltbVRoSVF3L3Rta0NnNGVKazdTY1dwNUVJNmRmY2NTQTk3eEhnSjN5?=
 =?utf-8?B?bGhuVk1SSlBBa0FJblI4Ni9LdHZZSEQ0YTE2RGVySXpLSTc5V2xpUWYzN09C?=
 =?utf-8?B?aG1OVFZXbTVyRjFLN1NLcCtZSU1LTGFDdTkvUmNMMlBXWmZNTDZDTG1PRFVk?=
 =?utf-8?B?cG1uMDkvUGtCeElRVktXRUdPT05SdXR3aFVoaVFvWXJBWENud0Z6bXJ0aEpn?=
 =?utf-8?B?bUtobnpFd3JDNHlBRlUrVEI4OW9yRU9MY1FoNXFYYkdRWDhsRFZOK0xwdE83?=
 =?utf-8?B?T2E4YWxIMTVUZmVHMVZxOWc3TmdSeGZXN01EUUVMZWh4OUhHQW5iUVcwZW9j?=
 =?utf-8?B?NTVPbTYvZ2xmZDhVNk8vLytwdFdubFMwOVZKeDgyaEJKTkRLcnA1R1lWbFl5?=
 =?utf-8?B?ZDZQWG4rMGZMRGRBLzBOamNRVCt2UmpYUytSOUdvS2ZoWWwzejZBSm0vL3Iy?=
 =?utf-8?B?em1NUnRiZjQwR0I5aE1VOUNPcGNua3gxRnNualE1clZRZVBGMnlxSkJSYWNq?=
 =?utf-8?B?NHljZUpOZ09RbGNDZEk3VnBkb2VyRjlSMVRLRVFaSW1RRFlEOVlDemxMbzdV?=
 =?utf-8?B?UDRJWW94dk9tMzFsdDQ4UkZ4L2h5TTRCNGhIY1E2Rm9vU3RYWlNESUQ0WXBa?=
 =?utf-8?B?MnBqcUhNYkI0dnFYeXNBQVZQSFp3cTFtN0RISFRpVXpGM2I3Ri9aQjk3S2Ns?=
 =?utf-8?B?VFhyR2ZsbHBWT2FzcjZiK1VVeUlyQVB2eHBaQXVVc2hDbGdyd2xtUndsUnI2?=
 =?utf-8?B?L21wZGlHeFRiVEpYaC9JR2JzVTV2VWtheThvS2lieE1yT1B5VkFvcVpvYkx3?=
 =?utf-8?B?L3pWejZxaHBEaWtaRGRWOXpCYllwZlI2bUt1bmpBalZ2emVjZ056QVBMbVZR?=
 =?utf-8?B?NFhHSzRkYVgwR3ZjRG9DR3JCWUVVaGJieXVMcnZFaCtPU2kvUUFwdlB2ZlZl?=
 =?utf-8?B?bjVPekFBamU0d3c2aWpldFpBQ3kwWmo1bHF6OUpVa09IK05FWVRjR0VhS00w?=
 =?utf-8?B?N2VidnJ6SkQweTdjOVhLdGVVK1d6UitNUHpwVXpDTVB0V0VpbklUb1RlWk9q?=
 =?utf-8?B?ZGthamw5bGlPUDJuYzQxRFBiblZNOVgyR09YQXdUQ3ZVTU5tN3NRYW93dmww?=
 =?utf-8?B?Zm81K0N3QUMwTDd3c1VpMkIwZnhWSlJyeU1kcWNKMkZLbGVQa0lwUnc2U0dt?=
 =?utf-8?B?TXVCOU9LMXd6SUl6TFA0Uy9JeEJNdXZ1WG9vcVRsaDJ0ajJCMTJPUFAvSjh5?=
 =?utf-8?B?aGE2eGhRMGcvTHlzRkE4U2F2U1MxQ3lKS3JBNjhQY25ieEVWc05OclJLaUZx?=
 =?utf-8?B?Y2pyN2RjSi9OclN3UVNuL1BwaUVTRXYrK3RYMm5TWU1qdVpXcUNZSE53cGRZ?=
 =?utf-8?B?bVl1SU83YXJwYVhXZWRXTVF3K2gzR1RxRkZMN20vZGljZEN3bWxjZm9oS2JB?=
 =?utf-8?B?R25rRjNkVVNTb3p6akFMOHhkeG0yYmFSTUlsUTlQZjBlT2Rwcm1ROTdReWFa?=
 =?utf-8?B?cnl3TjFPQURGNTYra2V4OGRNdkwrYTRUZ2V0M0Rib1Mvdm9kRm1kMXdvMlBV?=
 =?utf-8?B?K2g1MEtBYytMblY2WVVNckg3MXB5cUw0dG91Umw3Z295WVZjd2p2Unp3eGRX?=
 =?utf-8?B?VzZ0Wm9xalFBV2RxRmxvOFh1MXlUOE1GVTFrWXFESGVCMnRYT2ZkSFFIaitx?=
 =?utf-8?B?NSt1bWRvUkNhcm12M045YnRpd0hjZjZJUUNiclZ5NTFCUFo5Z01qckRSTit2?=
 =?utf-8?B?RFRSVnBvSDdTMzNBcmlkMnFDblMwaUxVUjQzenV0ZEhhWG5CS3dobXNoVkx3?=
 =?utf-8?B?TE9IdHJlVWFQQXZtMUJVN2QrekpxcEppMDU3bndWVlVkWFZXTFJQTzVZTy9T?=
 =?utf-8?B?czVvM0FYMmd6cXhLdWcvZGsxdzhEMXNCZ0tscE04dDE0UGNWdDVmSHZOUDJP?=
 =?utf-8?B?cXlSQlB0bWduWkVYdlVnVzVzMGVITVdDbTBUY3cvd09Ib2pPNG5MdkczSnVx?=
 =?utf-8?Q?GkyWqexJdTQmUFCTKNKokNqIhiAwQaaEC3nVuawxBnWJ8?=
X-MS-Exchange-AntiSpam-MessageData-1: KWx8A3/6BExF8g==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 55061ae3-f00b-4930-1570-08df4e2b0b9f
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 15:11:29.6426
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pwDysOvBmMtHSXIZJenqdRWJnrFjVphhGO/NpbpXiqbFQ5nUi/fEPu5AQ7+mcSe1yFhlEsJX4KQvyqbSLAcUfw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB524589

From: John Hubbard <jhubbard@nvidia.com>

Move the check for retained logs that the GSP never wrote to into a
helper, so that it stays in one place when buffers are added.

No functional change.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/logbuffer.rs | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/nova-core/gsp/logbuffer.rs b/drivers/gpu/nova-core/gsp/logbuffer.rs
index 40fb6682d83d..bfc1712ea458 100644
--- a/drivers/gpu/nova-core/gsp/logbuffer.rs
+++ b/drivers/gpu/nova-core/gsp/logbuffer.rs
@@ -175,7 +175,7 @@ fn retain(&self) -> Result {
             logrm: self.logrm.snapshot()?,
         };
 
-        if logs.loginit.is_empty() && logs.logintr.is_empty() && logs.logrm.is_empty() {
+        if logs.is_empty() {
             return Ok(());
         }
 
@@ -221,6 +221,13 @@ struct RetainedLogBuffers {
     logrm: VVec<u8>,
 }
 
+impl RetainedLogBuffers {
+    /// Returns `true` if the GSP never wrote to any of the buffers.
+    fn is_empty(&self) -> bool {
+        self.loginit.is_empty() && self.logintr.is_empty() && self.logrm.is_empty()
+    }
+}
+
 /// Copies of the log buffers of all GPUs that are no longer bound.
 pub(crate) struct RetainedLogs(KVec<Pin<KBox<debugfs::Scope<RetainedLogBuffers>>>>);
 

-- 
2.56.1

