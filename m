Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.126
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798644147;
	b=c6KslpQf3mqCCEEOicZZE8XMQN9uKkuOJSiWt7ceadZhqCRlMnbuy9l0UMsbQPI7bpcp
	 e7D2PD8VxJb4CCvHc4leAbHLzC2YaQc/l/HjnzMQlvUk79wMPX+Y+vmsL9p6dwxjvnuXl
	 H7V5R3eDDY1h5e/qJcN4GXl87pAzySQ8GoPdr3feB/gFiX5cMpmR41Z1kstkWRZBYOExE
	 AjOJQ/t1Wi9AvEtS9kgyzRCB8oVCvSWS+RgmVDr4Y7L3t0HnALCYJVOsBsFSOl4Zmk8t2
	 xzrssJhG+4/ylNXPkd3h102aLnlor+iW9ptGF4J3HJiV9NlvqDe7sJgl62QBL+whgog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644147;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:From:
	 To:Cc:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=HSMIsAH5JJS9EEogWjGUUbi6/w9JJNrf8RP8NmH9lY4=;
	b=yS9kCgFcZBG0p3d2mbFLdybgNaKZ5d2AUiQ2R3X/qjL0h9PkLlZ0YlfSUyfMxFqG4XxT
	 LBlXc3ngUvOZlDmvsg1SVxB3CRbx0sXKub1g/R0VExYCyb07T40n3h8E5Yy86U+wiEfn5
	 Q+j5/R/0Uzhfyugfl8AQhpfALjJbTJ27hP/VmMdCf97/qPIj0AKb6dOOZSvo+Yx0fxn8G
	 a5y+yICDARmTqAb7GiOYvHxxIWZqr5Y0s71Tsy+c/m88ZKbnEyVcUPAASmFl/Ykm3nzFt
	 3ngp/gX3atSkCR4f7afpXaEML6i4XqIBQjlfEeSEqAOl9SQHxgR/b/ds3z7NQSuv3HQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=tShzPFFG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.126
Received: from LO2P265CU024.outbound.protection.outlook.com (mail-uksouthazon11021126.outbound.protection.outlook.com [52.101.95.126])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D519606A693
	for <nova-gpu@lists.linux.dev>; Wed, 30 Dec 2026 15:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D519606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=tShzPFFG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lgJrCQHfBYcuppd+J0984jS6RAfr6/fPwa6+B2Kftbruid5/NFqCqOg34bUtZ/8H/vctEs26uNWU0er5VZSEBXPJxBV2h6qkOkLB5EpZJ+ubJtbbvghrPrS3is1zeBBa/VAkdG+3qLvlsrt1VY0vl/YqwHHA/2bKfc24UlPm1ljh0CiV5LClGYmotqVqDjKm9bg5E+MB9KOlPdjFq4zeT/tZEE3rCIbSwVXSi5ts1frh/mz/M8ImL1MxGuu+JXg2e/ccNmk69wTuWK8J0L+EMClnCNIqvsQZNpbsbwMQb6D3ZoEj+qiM1++FttVtzVPzpc1O17wE6fSoOn+h8/m7+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HSMIsAH5JJS9EEogWjGUUbi6/w9JJNrf8RP8NmH9lY4=;
 b=BL275z3L01U3uRh/zBzAscBVNq3YW05RpduZKqo9E36FR4OAdXZLKIXrqRviskXS97hdwMoVQlRMtnpSjQYzvsojWddYWAugIcRYpEHAURcXACqkXY/l8VSpI0iOhbWVmopfKWVJ+s34R0wY6oWebw0B++BHzr9j5wjKPjpDrP+hIP5qTtI5rjADH+0F0CwQ3w6h3E08OeWzTeVEaGZ97aVtVAjJV1M2P0vVp89Wfl2x+0PJSNwbLIUgacAS3TBfK7RTGLWKlTWhHdDyXcz4R1c04B+nJzgk/K/c7DgYdMTrJz3zm4At6eHymAGHXbToPzBDGvHpkEK0scrZ98O0zw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HSMIsAH5JJS9EEogWjGUUbi6/w9JJNrf8RP8NmH9lY4=;
 b=tShzPFFGkOrN4SGxZAzQ6jz5aLoWJd/wNIVEN7g971iuwmIJcRF3DJN3Er6ZpS6DbeuWmstggh9robrOubAIYARZwAzHBeeMYwZiVpB1hc5mczbv23Yz2AkN9nSwjk/SIZCtGGxmG9cjsaFYt+aJlrL49YnlyH09rqqdPcyid/M=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:1dd::12)
 by CW1P265MB8991.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:271::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 15:22:22 +0000
Received: from LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM
 ([fe80::2c75:3e95:64e4:65fa]) by LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM
 ([fe80::2c75:3e95:64e4:65fa%4]) with mapi id 15.21.0779.004; Wed, 30 Dec 2026
 15:22:22 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 30 Dec 2026 15:22:21 +0000
Message-Id: <DNY64VN8MH8F.304FETD1W4GXR@garyguo.net>
Subject: Re: [PATCH v2] gpu: nova-core: wait for FSP to become idle before
 sending a command
From: "Gary Guo" <gary@garyguo.net>
To: "Zhi Wang" <zhiw@nvidia.com>, <dakr@kernel.org>, <acourbot@nvidia.com>
Cc: <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
 <alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
 <ecourtney@nvidia.com>, <apopple@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261230093717.210513-1-zhiw@nvidia.com>
In-Reply-To: <20261230093717.210513-1-zhiw@nvidia.com>
X-ClientProxiedBy: LO3P265CA0021.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:387::8) To LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:1dd::12)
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
X-MS-TrafficTypeDiagnostic: LO0P265MB4041:EE_|CW1P265MB8991:EE_
X-MS-Office365-Filtering-Correlation-Id: 133f7826-841b-4915-39ae-08df6688b360
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|261223233116899003|18002099003|22082099003|10067099003|261021121427099003|261022105027099003|261022075727099003|261021123027099003|261102123227099003|261009223027099003|261026140227099003|261028144727099003|261026121527099003|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info:
	JS4S7NnVNXJlSuak196hvKFZ40IWfqjNpNwLQQiD9nPDimGAO4ca2D+YhMi8nxps6XDQ5Qclkk2ektvlmmO+Qfp2/+A8Ym47rUnTRVpeT20fu73tcJjWmVZziIHhPrkPMAwtJUTKD6arK3PwjPm6363K30azPpTulo/0N9doVlEZqKRFnijbdkPJl5vI4eCjaooLbaDgkyLmkUG1Divxt7xOsEiPvHjFYu9BEoWK3r9lQCsRmjtMUhWM8d/0lr+ezClkhmIFZ/FeAxrWqF9UyxUU2mkCKMHNkbaLk+OlZP1Ap70kfg2fv+7+Clzda/I0qum6Pj24pblfxnjBtFY8WZNmlSaTqsn7spXbV5Zzufh2Q4RNbG+B2QOMfTslULXWPq+3yKal4d9skFHArB3UV9qD3QUeXxOWNPo2jSqo/iJ2iSxLsdMfE+LkMZKZpENPmrnoHsK9gMlxtw/uns2D374brnRXtc7KIenQ3dJQWOPOg/YABJOO9WENVTdrfyZvJsX/y5bQzpt0cBqiEPawcG4tNxjWTRlAz2Gj7+vK1FozfHWm+rHAmpbOKG7VJHgHFUquGBdPVxi63yLzT8GryHMK37wAB+F62napIixEsa8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261021121427099003)(261022105027099003)(261022075727099003)(261021123027099003)(261102123227099003)(261009223027099003)(261026140227099003)(261028144727099003)(261026121527099003)(56012099006)(5023799004);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eS9FR2d0UDlUSFRNM2g1MzcrSGtURm4xVUxTdlJSbk0xQ204WDZWMDBKazM5?=
 =?utf-8?B?eDVFNmpUc0Nxam9FOGxqWjFGMEh2Rlh6ejE0bjJmQlBmZmkxY3V0ZjJ3VElF?=
 =?utf-8?B?QjNBS0F3clFDRDJySEtUVWltM3Q3UEE1WC9NdEpvY00zaFZBZHU3VTJqUy93?=
 =?utf-8?B?dGZZeHcrSmhvbER4TXdtakVJRDlKd2xVS2dUZkNvcEh6Tml6dEp6aTJGYVFF?=
 =?utf-8?B?TUdONGFiZWpWRU84WXhZaitadW1veWRNTVQrNi96ekF5MGlKL1lPL085SGs1?=
 =?utf-8?B?VDZPSzlWUzdLV2RjVkVtZDhidTU3R3pUc1ZDdHhTUk1Ic1krM3pyRzJDRy85?=
 =?utf-8?B?cHVSSlZQQWV2d0tGRGQ4VHM4aUJ1UnlvRXR1RmZtb2VPc3kvV0NzVlRBdU80?=
 =?utf-8?B?QzUrd3dkMi91SUlEcnJCTnNheEU1cXNPY2xXQVM2SEYxMDhEaG90ZTlxRkxt?=
 =?utf-8?B?TWlzaTN2OFA1RlB4dW5ndlJUa21ZZitySXd2eHltcGc5TVJ6RUE3SVZWMVNY?=
 =?utf-8?B?RXBhL3RjSDN0aFBIV3lDUHRhVU04b2VxanFzL0RKZHF0aEtPWFlrZDM2Zzlq?=
 =?utf-8?B?RUlBdzBrOHcycXlJTURZbE9DZXlxOHJJaUMzK3ROeWk2SWJDRGRSS1UwZmFN?=
 =?utf-8?B?eWJTUlhyeU5FT2dxQm1ZSEx2WERpMTBBMUZVNno0WGhPc0FTYU42c3VMVXlX?=
 =?utf-8?B?VnQ3M2Zscys4Y09HYUhjU1pWVWRtd0pKaGVNSHA3Y3NhRCtZL0FSc2o3UU8x?=
 =?utf-8?B?c01zMk5HYnpRQU5LR2I1MUVPa0FWUldubW5Bcm14QzhMZTZRclp5aDdJRFh2?=
 =?utf-8?B?a1JOMUtSWEZoZkNWUUhKUkJhT2gvNFoyZ0tBVC9lQzJNZkxuOXpyNzM3RU9H?=
 =?utf-8?B?ZUsyMzhJY1U3d2gvemxxQjVpZEp6aEtwSUhCMksyNDlENTBTeThmY082L2Iy?=
 =?utf-8?B?eUdiRFhZOGR1bHgrMXpjOFpqZVZMRmtjc2VTRFJFN0NxU1ZNOHJ2Y2NSVitK?=
 =?utf-8?B?RzdMb0g0R1IzYVZOLzFQb3Y0TUN1bmRCMjhZa3RuSTVpNVhoNmozemVYeWtL?=
 =?utf-8?B?anFNTTJTaWZybDR0STZrVlhrYVpoTVBWVXFIaTgvdWJDWWthaktnWWg4cUM3?=
 =?utf-8?B?bklESkU3aCtaMTRaS0JvNk4ydUhPL0UydFpqU3F6d0dyejFDdTlGU0hSMk1V?=
 =?utf-8?B?QmxMaFBVb1lhVE5zblRHUGhYVVcxYmhRTlVlVmtLT3lLOGRZVXVtbDdWZUJS?=
 =?utf-8?B?SEFSN0VsVE5yZnJSc0Q5QzZqVlRlbEhFNjNXQVdxYUNHV09oQVZERDR0OUxJ?=
 =?utf-8?B?V1prb2hndmhJdmF2NE1nSXl0SVZ4YlhwTzNtcVgvOXN0dWJ1S0o5ZHQ4cDBV?=
 =?utf-8?B?dmFvT2U5cGx3SXVJSEE1b0FLVHZHei90L0ZXM04wcXdqRjR4dmx6aCs0WFJT?=
 =?utf-8?B?aG1waUJ0OHNRNmtmamV0V3F0T3d1cHl5Y0JmdFFlQTZUVlZHUyt5bkRyVmZs?=
 =?utf-8?B?OUlrdXNvSkxhMGFoa2RESWhpWkZ4ZTZjTThDWjlRTWVTTmdxMGNZdHNiQ0kv?=
 =?utf-8?B?eDQ0S09Ya0VFM0VyWHdYd3Y1cXdRSHZVQWluaW5sb3pYT0JTWWlTNHV1OXlj?=
 =?utf-8?B?WVpoVHhQYUNDNGlUcWRKM2xrcXRqUnpyUWcrazV2ZGlENlZBdU5ZQk9OT2Vz?=
 =?utf-8?B?U2hOemFjUGhOQm8rSkZDTVZZV0FmS0l2akcyaDg4RnJVR0M5bUNmM1pZN2do?=
 =?utf-8?B?THJXWEEzRHhmVFpiT3pXaDJPZmpITjhUTWVsUHhwZks5VExtSzVMTTdITUR3?=
 =?utf-8?B?Z2ZuUEpwWSsvZ05yUEJDN3o5RGRnWHBRTUY1WWFKNjJUS1N5ZlN4YnhjZFpU?=
 =?utf-8?B?NG1GNWFsUlc0MTAxMTluYmNHNWVnbzRmd2c2cWE3d0J5aE9TSnlDOVpUZGcy?=
 =?utf-8?B?QmVJdWFJNlczZEhpZlplQm1yREkxUUZXcy9GYlF2Uy8vK3VQU0VOUnlYcndn?=
 =?utf-8?B?T3BIT2V4VU1ONGl4U05oaE5IVUswWjdpSS9MWE1yYjlaR21OK3FsNkhWY2hh?=
 =?utf-8?B?WWtlQU50RnJuZlN6eXNFeFNqcmRiRHFjMmhZK3RIRENKclo3dFVUc2crNGEw?=
 =?utf-8?B?V3ZvaDY5QVNnOHA4bE96MjdvZk15QTBLNDFNd2V2cEp5VDZuZ3NJdkhJM01w?=
 =?utf-8?B?VVF5cGJWY0ZsOC9DcDY2eXQvQXBnWWpnYTl1SHVIdTZ1VEc3bmdOT2diNVI2?=
 =?utf-8?B?UUxsbnQ3dVVYZm0zYlJFVW1FcGJObDdZTFl5a3BPTkhZbDBtNjdxZW5Ia25U?=
 =?utf-8?Q?qmCFvIeT2sKPKvJ7dM?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 133f7826-841b-4915-39ae-08df6688b360
X-MS-Exchange-CrossTenant-AuthSource: LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 15:22:22.2682
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: z4WqXlswBdbLcjopwPoekVB1Di+G92vCXiPjsFIO7lre1O/A6RrxvSai41mZ6GuCS8o08G0V7iILX7Tb817mYw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CW1P265MB8991

On Wed Dec 30, 2026 at 9:37 AM GMT, Zhi Wang wrote:
> FSP may still be busy after the driver has consumed the response to the
> previous command. In this case, the message queue is empty while the
> command queue still has HEAD !=3D TAIL.
>
> Writing the next command to the shared EMEM at this point can race with F=
SP
> finishing the previous command. With the clock boost series [1], nova-cor=
e
> sends CapsQuery during probe, reads the response and sends the PRC comman=
d
> (ReadVgpuMode) without checking whether FSP has emptied the command queue=
.
> On my GB202, this always causes the PRC command to fail with error 0x202
> when loading nova-core.

I think you could include the ASCII diagram you sent in last version in the
commit message.

>
> Wait for both the queues to become empty before writing the next command =
to
> EMEM, as OpenRM does.
>
> Cc: John Hubbard <jhubbard@nvidia.com>
> Cc: Alexandre Courbot <acourbot@nvidia.com>
> Fixes: ab42c32347ef ("gpu: nova-core: Hopper/Blackwell: add FSP message i=
nfrastructure")
> Link: https://lore.kernel.org/20261228-gb-clk-boost-v1-0-d420211c3024@nvi=
dia.com/ [1]
> Signed-off-by: Zhi Wang <zhiw@nvidia.com>
> ---
> Changes in v2
> - Rebase onto latest drm-rust-next.
> - Add the Fixes tag.
> - Document is_idle(), the queue invariants and the send timeout.
> - Log send errors in send_sync_fsp().
>
> v1: https://lore.kernel.org/nova-gpu/20261229090952.3742729-1-zhiw@nvidia=
.com/
>
>  drivers/gpu/nova-core/falcon/fsp.rs | 22 ++++++++++++++++++++++
>  drivers/gpu/nova-core/fsp.rs        |  4 +++-
>  2 files changed, 25 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/nova-core/falcon/fsp.rs b/drivers/gpu/nova-core/=
falcon/fsp.rs
> index 1296f8588eb3..d7030fc0b9ee 100644
> --- a/drivers/gpu/nova-core/falcon/fsp.rs
> +++ b/drivers/gpu/nova-core/falcon/fsp.rs
> @@ -130,13 +130,35 @@ fn poll_msgq(&self) -> Result<u32> {
>          }
>      }
> =20
> +    /// Returns whether the command and message queues on channel 0 are =
both empty.
> +    fn is_idle(&self) -> bool {
> +        // Only one command is outstanding at a time. Once the host has
> +        // consumed the response, each queue can only transition from
> +        // non-empty to empty until the next command is submitted.
> +        // Therefore, the queue pointers need not be read atomically.
> +        let cmd_head =3D self.bar.read(regs::NV_PFSP_QUEUE_HEAD::at(0)).=
address();
> +        let cmd_tail =3D self.bar.read(regs::NV_PFSP_QUEUE_TAIL::at(0)).=
address();
> +        let msg_head =3D self.bar.read(regs::NV_PFSP_MSGQ_HEAD::at(0)).v=
al();
> +        let msg_tail =3D self.bar.read(regs::NV_PFSP_MSGQ_TAIL::at(0)).v=
al();

Is the msgq check required? Also, I think PFSP_QUEUE_HEAD is always zero?

> +
> +        cmd_head =3D=3D cmd_tail && msg_head =3D=3D msg_tail
> +    }
> +
>      /// Writes `packet` to FSP EMEM and updates the queue pointers to no=
tify FSP.

Add a newline here to separate one-line description from details.

Best,
Gary

> +    /// Waits for both queues to become empty before writing `packet`. R=
eturns `ETIMEDOUT` if
> +    /// either queue remains busy.
>      ///
>      /// Returns `EINVAL` if `packet` is empty or its length is not 4-byt=
e aligned.
>      pub(crate) fn send_msg(&mut self, packet: &[u8]) -> Result {
>          if packet.is_empty() {
>              return Err(EINVAL);
>          }
> +        read_poll_timeout(
> +            || Ok(self.is_idle()),
> +            |&idle| idle,
> +            Delta::from_micros(100),
> +            Delta::from_millis(FSP_MSG_TIMEOUT_MS),
> +        )?;
> =20
>          self.write_emem(packet)?;
> =20
> diff --git a/drivers/gpu/nova-core/fsp.rs b/drivers/gpu/nova-core/fsp.rs
> index f4581eaca36f..34a74a2a66be 100644
> --- a/drivers/gpu/nova-core/fsp.rs
> +++ b/drivers/gpu/nova-core/fsp.rs
> @@ -450,7 +450,9 @@ fn send_sync_fsp<M>(&mut self, dev: &device::Device, =
msg: &M) -> Result<KVec<u8>
>      where
>          M: MessageToFsp,
>      {
> -        self.falcon.send_msg(msg.as_bytes())?;
> +        self.falcon.send_msg(msg.as_bytes()).inspect_err(|e| {
> +            dev_err!(dev, "FSP send error: {:?}\n", e);
> +        })?;
> =20
>          let response_buf =3D self.falcon.recv_msg().inspect_err(|e| {
>              dev_err!(dev, "FSP response error: {:?}\n", e);


