Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797578512;
	b=2/uYsFwchCOs+In+P1PMjBOGsxrpcvXCq1kg2S9hUzgvl2OuvQOPtFhFgDeyOcl8Mw6a
	 7wQWWVhRaU5MMmox7l0BNd7GJlTAC2Et12eucXMhY1cdAdBGWa2tFPKFeOAprfxileRvo
	 iAOSahh+wM6EKURYzgDSR/gCjAXEY660plsGWdri3WneWPANKrGrt61KKemwfr3x5OU5K
	 DkCG1/YE2QAgJC3Jf8Nm5qPDVP3YzZKTmUdi46iG2gQlXprD7tUwjnZB6MSecM/huS85F
	 20yckRPja1Q5coJ8u4864YCpWbTS/9n34Q5dIfZWlR7Fk1u+5e39HZK3y1PSK1GAivQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578512;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=0j7nkpSVf+aBrs2SyDuCcWZtgOXcNP4zl9s3W70xUFE=;
	b=2QUHWDEM3yoFjV1TCVUhcmLfgV0YP6EKAm4UmUXU7Vl+1TypOGD4Kn/AvbeeBa1u8jJQ
	 JdQZYOcCbpZxjVXPjGk6y3Cdm0it7KfWMQon6qCe5cOhcGhLayEuhRK7SLBGMGFKutxuW
	 Y05R87kQ46aX6EUAVGdxqiKNH7r7RkptEq6WvTbyRStE98JfD3tRFCmaAP/9VwIIzlJ0V
	 okGmMrmS1wOHayGSjBmzeB47Q9Jji2aoIhT62IrasC3yn+ZWaIbRodybkTlORm0dvaTil
	 93W10EGXcAkeSqnB1T3qnh7Ro1UY8i6pfCDA6utSr35eUm+XCYTyun9jHyNx3lWsljA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="Pf/IId8O";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.5
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011005.outbound.protection.outlook.com [40.93.194.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D71ED606A32D
	for <nova-gpu@lists.linux.dev>; Fri, 18 Dec 2026 07:21:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D71ED606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Pf/IId8O
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G+b/A1wKYI2bEZa2FAZdbfNApMhugkHuFCGy4IvmWs6U2sUjZvidXLAQnSkm1uqIMbFIHKEMDOF1XmXihCLOoCZXmY41uJeVOgzNx/MD/MbZEZ5ykQ5SQkjD13PSh4Ed81us7dZosCs3XhzfkBUMhLNbLC205c3Z+fJEihiDXSeVQZiWA3aLAnNjisPyor9dPzcDGkOrYCMekTGSsIzo0QTeZHEwcbkF43Tal7J/BXKXA13v8Ib6m06LF3msfnhXYhjYNWvKuM8l6Yebz0L2Ev9FfqlyP+VfuRWPq6bF16l8OoFku18GxMIqNAvRPKZF2DlnvnURp+pKHxKcHHsM6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0j7nkpSVf+aBrs2SyDuCcWZtgOXcNP4zl9s3W70xUFE=;
 b=OZkHWwAuwJZYV5EjSxe+NCyslllpEun9inYjXou7gc1U73x3KnWYBlH6pHEqQrJn7O9qJSG7FenUD64Fa/a7TEWHBbYQlCfyMoN3ycYjveq7vT1rvt02iy169wEISbrO87e6dyecN0YWzl5OmeRcO5X5QAHPhB2mgfbRCeKam4FVa2eu8jFX+mxUa5cJkyy1SppqGZV70e6vMlQw6mCibMU5CjK3kZr7iFHXYxEKYpIZjlSWaCOSThshos+tIJGjMnOgQ0dJQYWrHWoW9uNIF2qj9i18eV/SfhXQqc3BLX1zlH+qGJ0Z1xZF8bGR/ckelVDelBnsrv8059b3VAJpCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0j7nkpSVf+aBrs2SyDuCcWZtgOXcNP4zl9s3W70xUFE=;
 b=Pf/IId8OCH9LbmufDVddWOZVB7a9vDhzu5vKVRy5WSqAJC2NyxynqM/tT2NUlHAq2M5bbfk8mw5kVn+SFnq+ATRa88bC4qRKSJAPEx/MwzC52X+dHQQGYqZvqw1W5CX8QCVE9aQmwASUOGbyvTXsa9hjRLvvxnB+IcROiXqYbOcw/qNDFkv8l+yIYiXyQQT/TOoxQVMq4aLu4W7aFHn0j7py3W9LWLi2PbY7CobjIxKqYqFuQLMw7zMudlpnb4ty58FUoy887SV3kFgUwvcp5OZ1SpiYuFi8m00saXTxfndtvhVOAycKBzfcl2hFm9dALViv56vUmUVvt+bvbMIucA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CH3PR12MB9453.namprd12.prod.outlook.com (2603:10b6:610:1c9::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 07:21:48 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 07:21:48 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 16:21:45 +0900
Message-Id: <DNNOECYSBZPL.3G7P80AY9RQT8@nvidia.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "John Hubbard" <jhubbard@nvidia.com>,
 <nova-gpu@lists.linux.dev>
Subject: Re: [PATCH v5 0/7] Transition nova-core to use TLV variables for
 heap sizes
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Timur Tabi" <ttabi@nvidia.com>
References: <20261130194045.358943-1-ttabi@nvidia.com>
In-Reply-To: <20261130194045.358943-1-ttabi@nvidia.com>
X-ClientProxiedBy: TYCP286CA0002.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:26c::6) To MW4PR12MB6873.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CH3PR12MB9453:EE_
X-MS-Office365-Filtering-Correlation-Id: 0a180f2b-c824-4110-1c76-08df5cd793e7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|10070799003|1800799024|366016|23010399003|18002099003|22082099003|261028144727099003|10067099003|261022105027099003|261026140227099003|261021121427099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	XZHL8gM9ZbzH9pRNMKfT2W/89DImfTTpq5ZBpdDfkvdlgxX/LN4JIVkiBMdOLpLqZewDUATpM9y3tOa4PJPDRTMES8xaoCOOHjk2UUAzQgNxj36n7u83DIeT1zt3bOCFqJ09Hpp0/ODiw0JThlGRRofc15yzPbrawP/hS6AS11E4uVv0G/tVTfntghUIYImrhHvcbgvGk30roVcIm/shVrehS19nmjn9RIIPZXJONhWj0hFx8CJQ6PG1XwYp7QfGqpVWW7LT9ka2QXc3T1y6Wsrh1zdliaa9WXm7Itpf1W6pzXB1EpGfFKiHfli5m91VdeRx+niBKNsF1Sn7g5+PcpqHLNY157R3aoMrkxHTYEfdayVKg2AfimlslD+wk+ooDwV++ausNUWukSBZO670b/RzuCXV8fJXC3rO8NLlsopEvBYS96KqrlMUoU8vsRMpP5nPzb1xyE3UjLxBVVImZvFYNPtlXHZRA/cy2CtvLwJfjiuY0HfOQC5Qesmmc4uGwNRoNI9nzNUF5ew3dExKjkwy2CETliDY7KrK1SISYyaU7oTq3CE2/FdnAIu3R9xwmSrHst0e6U+YXfmlP/Y8g8QVhwvGWWuyQeSfOpnTrFdxObdEzEddh3aHjxvdBCVsylMvwlPAqg9w4EMv2Mh2EDD+VOCTk1Tb/KiLww/GVns=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(10070799003)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(261028144727099003)(10067099003)(261022105027099003)(261026140227099003)(261021121427099003)(261102123227099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OFRrWUZhYzF6WHBURHU5YzNXM0hHK2VMRXVKMGk2OCtPR0NGSU9rZm43eXNu?=
 =?utf-8?B?YVd2YXJpZEswYnN0ZHZMY1dVekJQeUZHNFBzbWdvNi9Fd0FycksrOTM5ZWtp?=
 =?utf-8?B?eWhVSHp4VExIeDNZUnk0M2x0TExXakJTNVZhZkVtais0ZjFVMDdubXNLVXRY?=
 =?utf-8?B?d3JuaGJYQXQ0WHNjMjdTUmcrU1JqRjJrYXV4UWdoQlBQWDVYclhIMGx4emxJ?=
 =?utf-8?B?K2tKTUNlYmpxOFN6ZVRSSitzWXNaeDVXbi9pNktqS2dDM2R4dm5tVWVvTnhO?=
 =?utf-8?B?b3A0V1VrTEp6eTkwWStkVnJ0bG5tY1FqbjBMVkczVy81U0JJNklFYkt3STUv?=
 =?utf-8?B?VUhwVFI0STNRdm1rZGZjVkdlS3pXUVVLbStYUjNHUC9xWWhHWGwyblE4TjRl?=
 =?utf-8?B?MzBnZ3o0bjh1MTlFNFFaUDdnai9Rb2U1OFRtcm5nVGl5d2hmL2JFTERhU1JC?=
 =?utf-8?B?aWFCRW04Y2I5Qkx5UndPOE41YlhLZm5jcW5Na0lJRkhwTENLdFdjM1gweDZI?=
 =?utf-8?B?aEl5TGEyenpWOW10aG5GV1FXdy8yNkFwTzBhak1mb1E5YWVUZlNETi9BQ0VU?=
 =?utf-8?B?bTV1bXdQbVhNRFBpZGxBSitRTFlDR2ljQUxqd2dXTmVGSWtSM2t3TTBXTFBL?=
 =?utf-8?B?MUpPMDRvM0hlek0zTGVKZnlBMW9vbURudjIvZHN6RlpFTHhZbnFGd2FFWEZX?=
 =?utf-8?B?V0p2cmZVRktxYVZWbSs5NnlMeGxmUzR6dUMvL2R3dkhleTNCRlNtRGpaTXVG?=
 =?utf-8?B?blE4L01DZnNnNGIwc1p4Mi9qMFBWNlY2dXJEbFN3b0ZBdVNmbDdDZ2hRZTYy?=
 =?utf-8?B?dHhmc2VyY25wTWN5WWozUXpVL3l0Y3dKV3NZWTdabVo5dzhiOC8wYlBEV214?=
 =?utf-8?B?RWFUZ2JoK0hueFp6cGRwVy9LaUM5U1BrTkVoK1c4TVMydnkwS1Qyd2xzb0J6?=
 =?utf-8?B?Zk9mNE9ySUZKWW1EQ242N1BpVWc0QnJ1VWVwZmI4RGdibTVHUlhHdG9YL2t3?=
 =?utf-8?B?TUFQcVExYmdSMzF3NDFnaEZBdVZOM2dnY21ZeDZIejdLeFg4STdiRm9UYW56?=
 =?utf-8?B?dUJ5M0JaYzVJT3ZoYjBTdUdVVm5SUEZBbVZ0OVlDUDZhWVQ0cy8wQVY4ZGVt?=
 =?utf-8?B?NFdLa3FSb2d2RmNQQzJmbG5abUNYMkM4V1dWOXFmaW54dnlzYUxranBVb0ZC?=
 =?utf-8?B?enpMaGc1d2FneE1YY1daR01MVEJCVE9yWWJZdktBSDBPVk9PdzYyUUNOYXA3?=
 =?utf-8?B?bkptYnJQeEQwUWgrNUZEL3poQnZScWdPRDlkOXcxaW1TaVAwWmZyVFYyb0tF?=
 =?utf-8?B?MElRbEV6R3NDcjJ6U1FvMzVNRWx5QTNKMXR6MEVrZ3pWV2lzSnRORVNWT2ZY?=
 =?utf-8?B?VFEvdTZuMk12VjF5TGZJeXAzbHdndU54L3Y0K1Y0WFpqaXNhS0tmS3VtNmh3?=
 =?utf-8?B?TmNmNGdveHJxYkpucVdMam5qSkcxSXlMNzI0ZjZMZ2lHTGs3czBrdThIYWdy?=
 =?utf-8?B?L0NRZkM1cXhWK1NaZWZFem1IR3RFYnVreXIyTzNrRGliV2lFNVdFb3ZRMEh4?=
 =?utf-8?B?ajYveFppa2k3d3ZGc3hONjJTMWhzS1NxUVJ3eTUvWmtKY2pHM1dEMzFoaDNl?=
 =?utf-8?B?dDc2SkVpR3N0bW8zNkhTQlRZcmdXeHBXYXd3S1g4dDVTU3FvaXNLQURGaWFz?=
 =?utf-8?B?ckwyM2lUQU43RnVDK1Awdk5OUExmU3ZWaTEraXZKZyszSk9zUzdwNzZTTXYr?=
 =?utf-8?B?b0tmcFdISFExN2U0djhOeHljMFhFdjdmUlMvOTFhNDdYSGc1c0ZBbXJwdVYy?=
 =?utf-8?B?dkE4dHVTOHJHSzhiQ3I3d1NsaFUySDBudFV3Q2NUTjVSWVRKakwydENxTU5T?=
 =?utf-8?B?QXVWMGxiK1drU2tvWW5GaUVHb0EzZC9ZU0xNOHdseHFWNndUV1dHb0o4MWwy?=
 =?utf-8?B?UGU0ekVVTTBOY2lqSlhuS3VpNzVENUlpL1Z4aXpyZzJuN2FnUXV6K2RiQkor?=
 =?utf-8?B?WUYxditlRGdsNUx0QzFOUW11TzVNQW1vK25pY0tKVjNISnVYak1ybk9jZWFR?=
 =?utf-8?B?YkQwc2NldWxBQ3RJZS9JQWVsSXJGWHMvZS85UEZUbitpcW9PL1RHWForQm1o?=
 =?utf-8?B?Y0tLU21BT1l5Q0hhSkxMSVNYS3JRQzExcFVua0ZSek9ETExNQStwQkNtTG91?=
 =?utf-8?B?UlpzNlh0dmRtc3NGRm1FdmtsMld1UHZOS1UxZ015S1hKd2llQW4wZ2hBWVQv?=
 =?utf-8?B?NVdZdlBmSXRpY2dQMjcxdkowVGt1b3BxcFhpMmJQWXk1dXM0ZWtidUdhR1dh?=
 =?utf-8?B?NGRZYVgybE45Nk1FclRtMGFnaUpLMW9ZMjdLaVk5b1ZCSEYrUXVxd3RXa3Y4?=
 =?utf-8?Q?U1sYv0dN3d6RQ+BML1K+MUB/V6R0UeOIVdHZudxvDD9N9?=
X-MS-Exchange-AntiSpam-MessageData-1: ce8G+nX8aniGjA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a180f2b-c824-4110-1c76-08df5cd793e7
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:21:48.1007
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0xERj+e/WiP8oZYCqtFKYALvlJ9Z6X43XJvByBM4PcW0BWppPstPpqXUo5Nz2jrttwUzBXAoR3cIIjaNtIzw1Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9453

On Tue Dec 1, 2026 at 4:40 AM JST, Timur Tabi wrote:
> Starting with r615, the GSP-RM firmware TLVs (i.e. gsp.tlv) contain an
> an additional six variables that that should be used to calculate the
> various heap sizes that GSP-RM needs in order to boot.
>
> These values are specific to each GPU and RM version, and are obtained
> by scraping them from the OpenRM source tree.
>
> Note that although this patch set is necessary to support r620 and later,
> there are other, unrelated changes necessary to complete that support.

Applied to drm-rust-next, thanks!
