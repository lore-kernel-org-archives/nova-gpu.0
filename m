Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796785505;
	b=bbpfU3B5CSjG45jmnTgr37iJOIEdaYVo40epkDb2QK6tRYuYGlgkgxI5lHboztsUF+A7
	 BB5dNAU4NCVxvgRiWGhBTE0qmEVgMI1EziM4a54AHKrfbZdAxk0dWoiqXucL6H3JbMUet
	 8DJ6XmR1U+TB9LooXez3/bOOWcEtRzDaHGBJ3fAcSefh+PpLl4P7h4bkwpuxbzlxEU2QR
	 PGstsRMKdW5e0CIqPMmKzPZFDNni09sHOkIm+UPNS1iV99wPu700FXZGwb61RsIPuxokm
	 y6245JlosqI8iV+j2RoHlGNhXh7lSBQPV67eyfeeMpMONrkLpBqmzZae5SF+iju0Vcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785505;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=yAGn7v9f0k8pth6pEf4Rb9VBoLaNzKDF8vlx6PdlUhs=;
	b=OafkaZcGhTcd+QEVuCpEo0RI9ZhgKEuNFDC3F4fNzeyXai+wuSIwLIgG48vel4ynxUOw
	 081z7YPAxH0d6dNMaj2ge1SKZOiz+dv3PCg+u7jugZWT0/9DdiKijK38TBkldSlWISHq7
	 U8CTQ2ebN61l7Is0QzuCvvRWCr6pyK0d1CealC2QzGdpbzHMjD0P2lY6IIXMzMWKi+p6l
	 Cb9KosJr+24KS7XKD0MWrKtY2W5nLozzGdp1852pDdJJAbGaMcoYjufy1NYnFutGf2+n/
	 +VSIV+8uRM30z5LWZ2N7WmD9Knr2d1uA1V1q9pLiVH7RP6didqHo2ttvHDdiUkLQanw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=V4AxPJuh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.14
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013014.outbound.protection.outlook.com [40.93.196.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF9A606A31D
	for <nova-gpu@lists.linux.dev>; Wed,  9 Dec 2026 03:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EF9A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=V4AxPJuh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LOjiw+v3QVAwJKLLOmfY4DAPuD2/dOzT9TiVb4AzNWF1nQsAB+iard8wBcYa4izD7bxFQh+unhJmbJrmHmvzqqN9Axy0uokUhaWL1dBuJGDfMzWK+l5iysj5pF0J7amK5L4oWO4L0EHcpGlFGqaAYrdTEFmfCP9A3DBNXYPq8l80jqn7T4NCj1YJVzO6iHj9ALdKktQ4m+P2FsyuRG0aLYUZvX/oWc4eBYa/K/i6pEbwT0/1ic4ZslRgEn9jH8Dxm8f7auGRDjCUBQRcLmy4GX9TksS4QYq6EzWCKjyd/NmkPrOByUUiv7wtU5UEJ5C36NeSd8AjWwjKp6SGrnxJog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yAGn7v9f0k8pth6pEf4Rb9VBoLaNzKDF8vlx6PdlUhs=;
 b=jRtnk93zIryHt+NIO89+maV5GZvLc9juzbax/7MtYPKUVPDcHC4GqnKTLXwuRG0AsPtl3HMpyOzX3w00TpIQwJa/EMRjybQXfbMAU2hqiKJX27s4B1fNwQTAPlIYn+S6PpuLmmBe2FIRpwWE2sFK216htPyeeQm+OHmPCh15b/GSbi+V8rQInuODes08qtqJTUg1tni4wqE4PKU0Y7QFqSBaYLWA0VLFZRpNrFxfk48bTg9wB4vOX5YU3xCOLhPtVBDLUMZaHxmNVZFILOUgyp7ujusHWb8tcXCSUbNnPUt20wpQvmFC/eGPra1Z+FnMPD0t7HrD7Gsac+ebPPhy0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yAGn7v9f0k8pth6pEf4Rb9VBoLaNzKDF8vlx6PdlUhs=;
 b=V4AxPJuhqgWJRf7ACWGh/bjlHtZpv35cdndVLYFRz7DYP9WFAX/GQIAYKtICMhxf+HvD9T08b6lefq4E3M+8zABN8A01dXemws26d54KeGFUzF6BXPq2JRBjllE3BwjNzlAvY7uY0BqVQLcLmOkZ0cyitrVJ3nj0x/LWPdwoTc8tF6y0Dn5FuXZSSA6xGzUn/Rx0NGFUTsMEzUQKicsyyO8F/WLpTq3yJ42IRwU/jup7QORxfEPVccZrOcrzNzdB/s+OuOg14/eP9xGH7Fa2vp5ZAmYF9DGq6Sc/xNGQxn0nvmhD9t/zz0H5UjXjYzKwL4aPwZxNS3FxmoJw9gqEmg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CY5PR12MB6549.namprd12.prod.outlook.com (2603:10b6:930:43::6)
 by SN7PR12MB7912.namprd12.prod.outlook.com (2603:10b6:806:341::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 03:04:58 +0000
Received: from CY5PR12MB6549.namprd12.prod.outlook.com
 ([fe80::2cdd:a549:db13:202b]) by CY5PR12MB6549.namprd12.prod.outlook.com
 ([fe80::2cdd:a549:db13:202b%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 03:04:57 +0000
Message-ID: <e2768add-33aa-485a-83f6-401011ba5495@nvidia.com>
Date: Tue, 8 Dec 2026 22:04:54 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/2] vfio/nova-vgpu: add the Rust VFIO variant driver
To: nova-gpu@lists.linux.dev
References: <20261204144900.286240-1-xinmengs@nvidia.com>
 <20261204144900.286240-3-xinmengs@nvidia.com>
 <20261204161200.59447621@shazbot.org>
Content-Language: en-US
From: Simon Song <xinmengs@nvidia.com>
In-Reply-To: <20261204161200.59447621@shazbot.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0102.namprd03.prod.outlook.com
 (2603:10b6:303:b7::17) To CY5PR12MB6549.namprd12.prod.outlook.com
 (2603:10b6:930:43::6)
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6549:EE_|SN7PR12MB7912:EE_
X-MS-Office365-Filtering-Correlation-Id: 8399f281-fcc8-44ef-399d-08df55a1347b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|4143699003|6133799003|18002099003|22082099003|10067099003|261102123227099003|56012099006|261026121527099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	HGg3/PVNPVkMmWjz6U/RiTnaB7wLyf41/xo5enXl+VsKbVoMLmLlPc0VA4SDyJTmFx7BEsYd8kcLI6tQx4bIq5Gmnt1AYfFtULAsJQrJtWr4jXrylrLkCy2R+CbwicyF4Rw8wf5rG9LXKaKH9DW/STFf7PxjYpE9QjrpMCZk7rNbCQq0KQGVDTIY+3klJRRXqcSy2bylDNFhrzy72NGB7R/fVDDnI1vEuVkxvsFaF6GyzPm+A6ftA2k2jbse/0oh0G6L93bRQiEjhHVxvGmRtLQMLyhbqL0/9uGpzSbLA7hGjUOW5Xcxv/MjasFL9jQegitK+01prNvbPOCCFJRcvZowfRhjLPd9PPTPpb+I0h/ZllBhQmxN1wCXfaydz6bLk+6/QDJADFrM63pKPpc4Kl8JFwt8NNFKnOFdlnYhdQ69k8azxUb7FM0yVvkn+uPGiaaGUI4ipZkBuG90x+oXPekRn8mKWxzxRQjPUkrjz6P+johO7uu8j0YQJyQwH7yHkRuJqDprS5BwE/0XjJRsstZkLAUHgWh22SEtc0uGTICSG+uabGWmG/WCgZwWsqIQC9i41PV7IngBh0rRLYZnXQvwKaz4wH7KPh5N69HzWY3Wy3/97md6KNJRdcX02+7q
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6549.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(6133799003)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261021121427099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Z1hyRG1FNDVhTlpsRDVHNXBMTkNlQVBwdDNsNVRkc3FiNnpNSzBwWUhUK2Ry?=
 =?utf-8?B?Q1JYTlJ2WklKMW9mUUptUlM3cGw3R2lMbVhYQVA2TzNZelQzMCtkMnJoZG9m?=
 =?utf-8?B?VG0ycVBZU25acTEreXlLZStiZExuYkhTTmpvOU8zaFROd0hXVUNEYjhibVpR?=
 =?utf-8?B?MklWSU14YlJHNEdIK0FLVWtkc2xsZElocEYvOCthZExxY3VraUpmZURZTE5a?=
 =?utf-8?B?V0hORnlqMVdHZm5IOSsrMGZLd1diak5vN2hWQTM3a3E5UU1INWJnSW1VbGZk?=
 =?utf-8?B?aW9Qa2xaTjFXRi9nNC9mMERQM3JEMTdJWE9icnJ1aC9oQmNweExLVmR4bXBa?=
 =?utf-8?B?aTh6SUt3c0pFRVQ5RUZiYnBCdUxmVit5SGlKWThtcEpDUUZMS1NiZGhNNHdF?=
 =?utf-8?B?OW1jTzk2TmJtVThwUjJ1alJFK3FYZXU2Sm5EMDZsQkJtYWUrcytUeVRRblp3?=
 =?utf-8?B?Um5CUm1QemhiSE16RjIrMHV5ZGE2N3F4N3pDbUlUK1dDcXFRSlF0TGdTdVBT?=
 =?utf-8?B?RjRqMGUxeG8xZFRGVVVMSUo3YU41OGZPb3gvd0dMSzF4WjliclVDbTI3cDdC?=
 =?utf-8?B?cG1JVG1Uc05nWVo3TU92TksvdGRlc2NwaXpuYmVnR1YzdDNaNHAzR0p6NnFX?=
 =?utf-8?B?RnFNcU9tTWM5U0RKbU1oaUo2V0JMck1GcVd6MDNqVm05eURXWnBraTN0dFdI?=
 =?utf-8?B?UFNURGs0VTh0U2lZQ0l0bjBjOW1qMzV4OXhnUHI0M2JpbkY0dGpZRFg1dVYr?=
 =?utf-8?B?TkE3VmpxL0xqYkd3M2pSQmwwLy8xbzBUK2hZZC8yMnFQY3V1dExraSs0YW9u?=
 =?utf-8?B?a05XNTlCbXhqaVl0Z0lnV2ExZ2c3UW1tU3I4VEg4WTBrL0c4RGxEZGUyaWww?=
 =?utf-8?B?cHNLZTYweXZQMFVRYlUvT1VCT2Y1MkVOQ3IwaEM0WUFNaXJNNGhvQ01SbHFN?=
 =?utf-8?B?eU5KUXlHTkVLR2VkK0RJbDgrS0g0eVZ2enBvWmJaNkJROWI3WDFXb282UHhE?=
 =?utf-8?B?RVgrcm1QSzMyUHhzZm01R1VqYWVwNkVMQ1B4bnVTSWpIdlpMNi9RU1h3bTZh?=
 =?utf-8?B?S0NYM3NKY3ZOM0t4REJsa2ozZUpHMjlZMDAzRjRzTUM4N0NHbDNDQ3JUbmZX?=
 =?utf-8?B?SitGSlprQXJRZVM3UTU4cEhFVGtWTE5MODJ0Z2tnRVNOYnlqbFlDQnlBOHM2?=
 =?utf-8?B?Y0FEOGdZVWhnTGZBSWsya2RRQjA5UHlkZ1UwK2cyd2pBQkh1Z3dLNEFORFRm?=
 =?utf-8?B?MUtYZ3ZBQ1ZMMkxuTlg4TUZCRWZtR3h5MUQ1NW1FWmRMQlVGYmFUbWNodGNN?=
 =?utf-8?B?TGVFRU1ESGZLQ0dMd0ltZHd0ZWZYTTNFekRISEU4T01zWGF3dE5UUWZseXVB?=
 =?utf-8?B?Q0gxb1RWb1hxdG50NklSUGcrcHpKZGRXUDdDOWdBZGo3di9sKzBBUXRkS2lG?=
 =?utf-8?B?bWxTWFhzbUQxL0k5ZGtEWmZvcHlndWVjdFJldmU5RXpnLzZyYzZXemdOR1hI?=
 =?utf-8?B?MGxPN1VKK29wVkdIL2RCUEMrK05taVlZZ2gyMklBT2hWalptRDhhNndFdXVj?=
 =?utf-8?B?VlpOWWI5czZyUkN2UXFkNDBzVUgzeHdkVTBNLzJUd2dCQUhDWG5kaEhaRlBk?=
 =?utf-8?B?UHdSRzhjSUMwTHNOUm9sTHFTYTRrTjlOYXZ5NXBhY043MThDTXRCRjZlVzNu?=
 =?utf-8?B?TUY0R2xCdG0zRTF5UGJPTGU3VEQ1ZXRNVTlEZEFiWGY3aEVOTzBsaWhkSXkv?=
 =?utf-8?B?eG1WNXlJaDZrVThjVVZlSXRSQkFyWE83bHV3SytxUit0OWhEQ1E4R2MyNUxl?=
 =?utf-8?B?WnI5ZUVMSWFidWo4L0R5VkFuQlhKSnJ5SVdETGNveUZVbC91Tnl3ZnNMSll5?=
 =?utf-8?B?VTF5b0dtY2RYdmUrRmNQaDZ5dEhtTml5cW40anhsZmVvWkdUY3RadERjUzlO?=
 =?utf-8?B?c2JxZDBDeFVFNC93RCt1bFF5bDd4UXZMTElweFBQUGZKdzFCbExpY29WdlpV?=
 =?utf-8?B?cElPcjNuaHN5cURUOGVVNldYa1Z5TkUwd0cxaW5acnFBU0xFc3ZpY2wwaWFr?=
 =?utf-8?B?VlBWSVc0Zi9HOCtlY0JvS0pvTXVsQmVmWlFuZnNuTmlaanhFVlRLdFRiWWZ3?=
 =?utf-8?B?bjNSejViWUZta2tNd1M5eE5qcGk2WkZsbUE0aktEbitwYWU2RncvemhSbWl5?=
 =?utf-8?B?bUdBYW1iK0Z5c0FCbXdBZGVZL1gwb0szZ2grTFJSOTcyUitQUkErQ0lQdXBE?=
 =?utf-8?B?UlVnNUhEaHFKQ1RGSDB4MlZzdVAxOXJwbjN6MWV3UGhVYmJBdHp3TmVIWEhw?=
 =?utf-8?B?QU1aU0xPVlgxRUVidVduVk4zb281M0ZSSjIxZEF4OGk0NTZlemJNZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8399f281-fcc8-44ef-399d-08df55a1347b
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6549.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 03:04:57.2087
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: co0XqAlcoCYnAUDokvvzE39q3osjly71busson1QfDi7DAbH34afEpnjHcBElPjMd5KOwgHw5xGYVS6+8ztJzQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7912

On 12/4/2026 6:12 PM, Alex Williamson wrote:
[...]
>> +                dev.set_device_id(info.pci_dev_id as u16);
>> +                state.active = true;
>> +                state.reset_error = None;
>> +                state.fb_bar_reg = 0;
>> +                Some(instance)
>> +            }
>> +            None => None,
>> +        };
>> +        Ok(Self {
>> +            registration: rd,
>> +            instance,
>> +        })
>> +    }
>> +
>> +    fn bar1_size(&self) -> Result<Option<u64>> {
>> +        let (Some(instance), Some(fb_bar)) = (&self.instance, self.registration.fb_bar) else {
>> +            return Ok(None);
>> +        };
>> +        let physical = self.registration.pdev.resource_len(fb_bar)?;
>> +        let size = instance
>> +            .type_info()
>> +            .bar1_length
>> +            .checked_mul(1 << 20)
>> +            .ok_or(EOVERFLOW)?;
>> +        if size != 0 && !size.is_power_of_two() {
>> +            return Err(EINVAL);
>> +        }
>> +        Ok(Some(size.min(physical)))
>> +    }
> 
> Why do we choose to clamp the BAR1 size rather than expose the physical
> VF BAR size and restrict access to the unimplemented extent?
> 
> Consider for example Manish's excluded ranges series[1].  If this
> variant driver exposed the full BAR, but registered the unimplemented
> extent as an excluded range with READ/WRITE/MMAP restriction, the
> excluded range support would handle read, write, mmap, the sparse
> memory capability, dmabuf, and even ioeventfd.  Additionally, we could
> drop trapping config space for BAR sizing and the region_info handling.
> And, as another bonus, you'd give Manish the opportunity to have an MMAP
> exclusion user before vfio-cxl lands. It seems like a win-win-win
> situation.
> 
> The variant driver reduces to open/close/reset handling, and just the
> subsystem ID in config space.  Allowing a variant driver to mark that
> as virtual might be a better long term solution than open coding that
> handling.
> 
> [1]https://lore.kernel.org/all/20261202093250.1683744-1-mhonap@nvidia.com/
> 
As discussed off-list, Manish's approach has its limitation as it allows guest
to see the full range of VF BAR1 while we want to keep it restricted, so I've 
sent vfio-pci-core changes [2] to allow variant driver report its own BAR size

In the upcoming v6 series, i will change the rust variant driver to make use of the 
[2]https://lore.kernel.org/kvm/20261209025018.1786193-1-xinmengs@nvidia.com/
