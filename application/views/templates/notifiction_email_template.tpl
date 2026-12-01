<table style="width: 100%; border-collapse: collapse; border: 0; border-spacing: 0; font-family: Arial, Helvetica, sans-serif; background-color: #efefef;">
    <tbody>
        <tr>
            <td align="center" style="padding: 32px 16px; vertical-align: top; width: 100%;">
                <table style="max-width: 650px; width: 100%; border-collapse: collapse; border-spacing: 0; text-align: left; font-size: 14px; background-color: #ffffff;">
                    <tbody>
                        <tr>
                            <td style="padding: 28px 30px; background-color: #70bbd9; color: #ffffff;">
                                <h2 style="margin: 0; font-size: 20px; font-family: Arial, sans-serif;">{{$title|default:'Announcement'}}</h2>
                            </td>
                        </tr>
                        <tr>
                            <td style="padding: 32px 30px; color: #153643;">
                                {{if !empty($name)}}
                                <p style="margin: 0 0 16px; font-size: 16px; font-weight: bold; font-family: Arial, sans-serif;">Dear {{$name}},</p>
                                {{/if}}
                                <div style="margin: 0 0 24px; font-size: 15px; line-height: 24px; font-family: Arial, sans-serif;">
                                    {{$content|nl2br}}
                                </div>
                                <p style="margin: 0; font-size: 14px; line-height: 22px; color: #555555; font-family: Arial, sans-serif;">
                                    Best regards,<br />
                                    HRMS Team
                                </p>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </td>
        </tr>
    </tbody>
</table>
