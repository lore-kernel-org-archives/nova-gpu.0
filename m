Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797577633;
	b=xnjDDDG6XBQwNkwJmnDREZJo+kU7BNHZRe4MXlJYiGnBp/5mnCaEcAfn+h7n3PU1o1K2
	 xQy8/VuGjd6PmG1SMqKeJTq6cZihzkzjHxxeko8alVxqH6GTXXP1S8dTPIxb5M9R5jPhc
	 BL6Z0PRYVAVxfILfQJvx2dkcbm6thI6fo8tbeg8oyckdFSBNNDykYsDTJJ9ffgF2nTAe/
	 o6p4819R1of55KTh78VqdWuK2mjQ4XcMyEIqKAyRX68+eV2QohKgooPid72Q1JoynrcRm
	 3oGUAgXMNJGWUKJv/5D568Ychhpoo6D7a6lgWOqk67WoTtnjQYLWzuaZrDQDMK0HBUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577633;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Content-Type:Date:
	 Message-Id:Subject:From:To:Cc:Content-Transfer-Encoding:References:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	bh=LIgbR2vKf0W0WcGcANn3HH8mmiY4gf/bqqRNS3RjNLQ=;
	b=jNElwRoRzhxvCUdNTRVwnY4W9VeLi/fQGnEouMZcln5S3Y1iaKr+ppWxmZnzkY+7J3gu
	 oC3kYjaIeaYslU0IMusy6cq1U1PQYgcFhcp9l5Ki1CkxJ6X1ED5GR+P4xcsAwF6LcbTdk
	 HmnjM5Zq6V+hhUrnD+GE939P90Y0hwTk7J1bVeC3RA3NNdBuWA8xcvXDIoQ024nxzU7QH
	 ZTjQXs/m0Gr3YOsMWtfvTey1ZgbQFA2ebTELpUQrLYtId8+XJ07OHIR4VPW5JJej/Deui
	 XMJLgTFeILFHZfMhsg4oDMmLqax6V1gxzw6aaa+STiyy1hs4QfUzv58vgs57Bo/LoRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="T7k/zj62";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.64
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010064.outbound.protection.outlook.com [52.101.56.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE7E7606A32D
	for <nova-gpu@lists.linux.dev>; Fri, 18 Dec 2026 07:07:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE7E7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=T7k/zj62
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KXpuhUAjFBnHXJMlm2jo2ZECVExb/sIQ5w41rNo1OLE6Eg+584hJ+BYyHltp3Z2/tTS3bDDfumPRkzar+2lWixQpL1Lq+Q8TDGllS0YUrstIl3eQTFqd9mZrhwXJeATAnnfQM468dSWeMxJk8C9xDwAj8F+Fic9QD13CqiSTUvW1Ou2f7+/tZsubRFhjBxPwrOL5X1Sb93TeyUln3N2l17IAYotCcwKUzqni6P1AwpUfTUtCqtzlvKpQ4MfDrRraaAv+gux8NZtoAbCDMCrAGxy1ZCI9umLTt3SfEzxgUneJFiccFx3mIH7MMXo9SYFQntTbUqXbz+bYsOTN493R1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LIgbR2vKf0W0WcGcANn3HH8mmiY4gf/bqqRNS3RjNLQ=;
 b=U5DyS8zQK/mIcyxfEmAEN2rgafHzkuZbFfPUSE5gFBsAF1sTRVU87HlnYJvyPokMV1e16wOWQ3xm7ACsYZ9CCf8oUoYskA8NtwDG0bCFIjhPzh8vYOqIZSOye6ddp17vg2WOjIh8iYxn4KTYQlgFp4XWNBq6G+OcQe9gj2ikp4dVVUcmR0TC8jDNMGgCT/Msj810xZwi7oFcAgCQNFCC6WLMB6Y+Amq4oi31T71L7FavWGYvOn6w0DNx0O53a3JqoW1gG0jC4zv2+OzUQutXFhX9SnhEO7cjCHV3JmzrwWxggtLgNXQl0P64mBwzeW8HQx7bt3m+nYJ91qECG8FOZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LIgbR2vKf0W0WcGcANn3HH8mmiY4gf/bqqRNS3RjNLQ=;
 b=T7k/zj62H0JsCVexOxdDmE7dPtdco1HqXunyIfbc+1YtNlq70c2HZvAjv4BlytVpU5nionKw1Xd8YB0ysCoHf0VCPw3pqk6yLoTwQk/OJ0V2Go5bn2G6Giwga0Xtc+rJ3cSJR4Qs+LZpcJo7WgQLafTmiUYXmPybx0wtuxJjjvMvm/cukw5Zh+XOjNK3qpZjTEMFCTvIGdIrUYA4tomUTi+zk12lIhx/sLDXPgGH6EWHM7m3Jrl/2l+3iufR50AoR4ylYqt4lTyCzww0EyUEGV0+B15pzoMcfJroyvbE9hV/AuG0ldqHEPEIsxXHdqj5p1W74xu2ASTLHfi1rPbBhg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by SA1PR12MB5613.namprd12.prod.outlook.com (2603:10b6:806:22b::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 07:07:07 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 07:07:06 +0000
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 16:07:03 +0900
Message-Id: <DNNO33ZKIQ6L.JXAHZ1GP0434@nvidia.com>
Subject: Re: [PATCH v5 2/7] gpu: nova-core: read GSP heap variables from TLV
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Timur Tabi" <ttabi@nvidia.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "John Hubbard" <jhubbard@nvidia.com>,
 <nova-gpu@lists.linux.dev>
Content-Transfer-Encoding: quoted-printable
References: <20261130194045.358943-1-ttabi@nvidia.com>
 <20261130194045.358943-3-ttabi@nvidia.com>
In-Reply-To: <20261130194045.358943-3-ttabi@nvidia.com>
X-ClientProxiedBy: TYCP286CA0362.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:79::16) To MW4PR12MB6873.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|SA1PR12MB5613:EE_
X-MS-Office365-Filtering-Correlation-Id: 4c77b522-8b82-4e06-2e9c-08df5cd58671
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|10070799003|376014|18002099003|22082099003|10067099003|261102123227099003|261021121427099003|261026121527099003|261009223027099003|11063799006|56012099006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	X9FIzUAy4Rx3RJ8q7Wvyee1zt33tq0b458ZM7RyJdqvgWR8P/LGikEK+LRbTSMOumJo4jnoLqr/Dje0HJ7L+vB+x656WxJPzwxs2Xv/EQd+5sFaWk1uBoWZyJCqNYFEL57JVdZwuRO69aqmjSWiAZzsdNiB+Ata4lESZfIFWGiwNbAp9eKrPQ6FTXPZF6H1W/SBHlIqSwNpTp9zeaivUq9dOuPcma13xwRkOgHsLxct1QA0wIb3l9beMzLyb3tjwWySioiWNs1XdxQGZcUD1n/7HlfWayjYZdo9dWQ8RXma9YicSjsj1HkmK/dZg4i2rjgvH6Gcl8C/jJd1KDidWE/BbBtFrrFZJjSt7BI4a3gdIc6CIhNSdoD6QmcBLY1/6mCL8VDjUVxYjpj070GVoxFLyDcFWkU+eFR8Y0oIysgNdhNhbWJwwHbPANk37ZzaRdihqVsc0tUU8yqEALipqA7rz2bEzkDW/RzSs1t5KLFriTS2ajoEgqcsIV6RCzDHunF8aYii41mIITVy+VuU5IrbmM+1wxmjFPF8MlGv+CKlrNZ+Z98TZ6H56leWv4xOqw8bBBSU/6zQEcgsmLv0yaf+YgKltYeXm9T1s/GALm/Z6ZIAzufPp4wEeRpw3tIHXBP/Tlw59yMgV04K9mScbY6gi+bn+AIXJWPicdZJ0MjA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(10070799003)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021121427099003)(261026121527099003)(261009223027099003)(11063799006)(56012099006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VUhQSE1jTUdxK3AwME1aVjZHQjJCRlRGT1hKV29mWmNhbG9PSzlXNzNNTWRY?=
 =?utf-8?B?c0pyT1NWQ1F5UzloZWhuNDhGQVU1bW91WWpRSm1EUkZaMTZsRXpwYUhWM1l4?=
 =?utf-8?B?YXExVTMyeUIzZWR5UGMvWStocXdiNjFRN0ZqMUd2N0xKbVNnb0Y1OWp0QVB1?=
 =?utf-8?B?THhaYmtYcndTUkZEakc1RDZGNmFQQ2tTdStRNUZJZFU0MlpaRzg4UUlkRERV?=
 =?utf-8?B?MkdSQ3ZIVjVvTVF0OFlWZHh5bk5RK3BGN3QzMysyN0QzU0RtUzVvRTZMWE9K?=
 =?utf-8?B?NEQ4NlZ2MW5GY08xUXZCc1JGV3h2YlNmTW1Db0hZTHFrSEJOV2t3eW54MXkw?=
 =?utf-8?B?Z2FqVDc1ektIKytIdjkyenNBWnRrdVBiTTdobEVkQUozODI5YThsNXlqd251?=
 =?utf-8?B?OGh4TmxHaldGS2xkZzh5V3h6dlFDN1ZaMHlXNWxKK0lLUkV5UDZpLzlCRVA5?=
 =?utf-8?B?Z2dlOG5xVEI3RGpldHdPN2NuWStNRmE2U1lIMkNXMWxwMFBIcVZqYmpQN3Mx?=
 =?utf-8?B?WmdRYWhwSStEVWpnTmExMjhTd2tJK3RBeDFBaU1zOUVKRTIxRmJvbnI4RlJy?=
 =?utf-8?B?dUtaU1U2TzBSVFJVejJtWDVOVzdkVEQ3eURBUVRNZ2pKSVlEUlB1Sjl4SUtX?=
 =?utf-8?B?SzRnOXhBWnQ1eVlPVm05ZHlaNHYxUktTa281aFpmNkkvT1RjYm5ybGppdVdz?=
 =?utf-8?B?ai9SRzRFQmZHdzRtR0NZb2xTUVQrUVBrbWhVZDR5RHk0VUc0OExDOC9qRHMw?=
 =?utf-8?B?VkFvUFBlTlVhMnJDY2NOaHpwbkNseDlUV0tydVdNeW8rUk9ZS1dIS0U1UC95?=
 =?utf-8?B?WTh6b29IQkZyZU9JaXIxUkR3UEtkT2l3NlFmTXBPM1hWcVM4SzY3QVBTWFMz?=
 =?utf-8?B?T3JoVU0wT1g0WXFpR2oxU2hua05sY2pGbWc1blpRdkdqYXRaTG45VFZITWRK?=
 =?utf-8?B?N2dGQytqaldyZDhKYTZDMlJBTngzSUFiWWlTNEx3MFlMaW1IT0NCYTVZSm8v?=
 =?utf-8?B?MWtSakIvV1AwcEQ2RUdhTmFxN0o2VjN2UUVsQjNNN1lnREMzQXcxNS95eGx3?=
 =?utf-8?B?TSt4dGlxM3AzaU5sVGxEeGRGTnkzelJwMWVDMU9odXZiV3RwK0xDeWRqN1Qv?=
 =?utf-8?B?VXBFUlI3V0FTekJvYVlJMkdwNVNDZWY5LzN3UVJBdGlNbTI4aElYSGFhYU1D?=
 =?utf-8?B?MzZjOU1HaGkxbHFnNy93N2xBUlFNT3RmcWJKaUY4SEVVNVU1TTJQOUJzRExP?=
 =?utf-8?B?aDRvZWliSWFpQkpRRVVYTklsVUl6RVZpQmV2R1hDQUFNZlZqTVFseWsyNWxW?=
 =?utf-8?B?Nm1pL2ZuejhCNHI0M0NHNGJpTE9abGMyMk9FSFhJd0F3T2xIUitjcWVMZVM5?=
 =?utf-8?B?UFJTT2RabE85QnJYcS9rWkJzSUoyNkM5UTZVN3FReG9RSVFRbnl4RU5ldVY3?=
 =?utf-8?B?Yy9zZ3BPYmxISU9HOTA1cWZMdEN3ajA0VEczb094Rk13Y0lCM3hDVlpwaGRH?=
 =?utf-8?B?bkdaYVEyeEhOOEpQR2ZSaDViWTgvWitkR0RZYzJKU09zdHd2bDVPN2t1QlBR?=
 =?utf-8?B?ai91Y1ArZW5SRmVNQ2lONXdmSjVPSDg0Z1lCN2JGRjczc2xHVlBML0s5ZWI5?=
 =?utf-8?B?YTZ4S2Y2djZJbHQwVCtySGN4RXo3bmE3YXB5UHZNUFhVSUFGOXRPTWpLejQy?=
 =?utf-8?B?T1hFU1NadjJoaDVWUU1ENnl3djE1QkpGbjQ0bUZpTGdPZUJ3YjFyaFBkV0NN?=
 =?utf-8?B?eE1ldDJDZTY5elFZdGpuZkVLclFwcktQOFNRR29sMms2akF2c2tMZkNTNFE3?=
 =?utf-8?B?Mk5NNStlTElKM2NiODdHTlRNQmk4WEczaWtuRmVYcGxNaEIvWVIxWnNlNFZy?=
 =?utf-8?B?cDNFVUxMWFpuZ1J4bWpoZUsrcFBYOGV0UTdNSk9KYW8rZHlCbm0yNjhKaHlr?=
 =?utf-8?B?RUw4NkM1VkptL2VEUkdPejRnK3dOeEVLV3dxeGhPU2N6SEthN1pDY1R4Y01V?=
 =?utf-8?B?YXVoUmk0QlRaMUwxVUJSWVhPL3lZWnJCbENFY3NsSHZRczJWZkt5UGZXTlY4?=
 =?utf-8?B?bm5GeEsvTlo1ZmFVRG96M0ZFMmJsM3lxaEIxajI0eXdXT05JZHA3VnZNRVp5?=
 =?utf-8?B?NzlXWkNOUm9PWFlWZ2EySXJOVS85S1VCTWhSL0dzZGl6ZWVwN0FzRlVDdmcw?=
 =?utf-8?B?elpqWUZCMnhzUU01S2lWaGxzZUs1Z3lxL3NBbCs5NnRPemVOVmkvaXA0NHNZ?=
 =?utf-8?B?dzk0VEg5dHJ5YVhMUGlhQ3JNbE5EejNqdXpHNnYxR3Z4Z3J4TlpkczdvZXRT?=
 =?utf-8?B?Q1B1aTRhQ0pYU255NXJuV0xiWXhsOHhVaU84dkttZ3hGaGFMdnBhYnVLUmpl?=
 =?utf-8?Q?e+8VXejYykLxz4Pe6hJXB0s3rdFF9KTC93kGogPQn59lN?=
X-MS-Exchange-AntiSpam-MessageData-1: R2caWhy6TdM84Q==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c77b522-8b82-4e06-2e9c-08df5cd58671
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:07:06.6668
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5NYlL82tQfakssbKrY87RDkMYOaTRJxc9677nUK2ztpJE9bnBdeGEKlMYIjCBM1uhPa4YouRBG9nQZijtFRzyA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB5613

On Tue Dec 1, 2026 at 4:40 AM JST, Timur Tabi wrote:
<...>
> @@ -85,6 +99,19 @@ fn base_rm_size(chipset: Chipset) -> u64 {
>          }
>      }
> =20
> +    /// Returns the heap parameters from the TLV
> +    #[expect(unused)]
> +    pub(crate) fn from_tlv(tlv: &Tlv<'_>) -> Result<Self> {
> +        Ok(Self {
> +            wpr2_heap_base_size: tlv.get_u64(b"HBSZ")?,
> +            wpr2_heap_size_per_gib: tlv.get_u64(b"HSPG")?,
> +            vgpu_wpr2_heap_base_size: tlv.get_u64(b"HBSV")?,
> +            vgpu_wpr2_heap_size_per_vf: tlv.get_u64(b"HSPV")?,
> +            pmu_reserved_size: tlv.get_u32(b"PRSZ")?,
> +            non_wpr_heap_size: tlv.get_u64(b"GNWH")?,
> +        })
> +    }

Could you document these new entries in `tlv.rst` via a follow-up patch?
