<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzẩảàèìòùáéíóúýâêîỉôûãñõäëïöüÿåæœçđøẵặằắậầấụờớợựừứệềếễọộồốịỳủơổỗ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZẨẢÀÈÌÒÙÁÉÍÓÚÝÂÊÎỈÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẴẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỄỌỘỒỐỊỲỦƠỔỖ'"/><xsl:template name="tbaoHeader_107_TB_BSTT">	
	<xsl:param name="mauTBao"/>
	<xsl:param name="soTBao"/>
	<xsl:param name="ngayTBao"/>
	<xsl:param name="motaTBao"/>
	<xsl:param name="moTaBieuMau"/>
	<table cellpadding="0" cellspacing="0" width="100%">
		<tbody>
			<tr>
				<td colspan="2" align="right">
					<div/>
					<div class="bieu_mau_div" style="width: 32%; float: right;">
						<div>Mẫu số: <b>01/TB-BSTT-NNT</b>
								<!-- <xsl:value-of select="$mauTBao"/> -->
							 <br/>
                        <span class="mtatentkhai" style="font-size:9pt">(<xsl:value-of select="$moTaBieuMau"/>
                           ) </span>
                            
						</div>
						<br/>
					</div>	
				</td>
			</tr>
			<tr>
				<td width="30%">
					<div align="center" style="margin:0; padding:0;">
						<b><xsl:value-of select="TBao/DLTBao/TCQTCTren"/></b><br/>
						<b><xsl:value-of select="TBao/DLTBao/TCQT"/></b><br/>
						 _______________<br/></div>
						 <div class="align-c">Số: <xsl:value-of select="TBao/STBao/So"/>
					</div>
				</td>
				<td width="70%">
					<div align="center" style="margin:0; padding:0;">
					<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>
					Độc lập - Tự do - Hạnh phúc</b><br/>
					_______________<br/>
					<i>Hà Nội, ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/STBao/NTBao,'dd')"/> 
					tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/STBao/NTBao,'mm')"/>
					năm <xsl:value-of select="ihtkk:stringDatetime(TBao/STBao/NTBao,'yyyy')"/></i>
					</div>
				</td>
			</tr>

			<tr>
				<td colspan="2" align="center">
					<br/><br/>
					<b>THÔNG BÁO (Lần <xsl:value-of select="TBao/DLTBao/LGTrinh"/>)</b><br/>
				<b>Về việc giải trình, bổ sung thông tin, tài liệu</b>
				</td>
			</tr>
		</tbody>
	</table>
</xsl:template>
    

	<xsl:template match="/">
		<xsl:variable name="tbThue" select="TBao/DLTBao"/>
		<xsl:variable name="NNhanTBaoThue" select="TBao/DLTBao/TNNT"/>
<!-- 		<xsl:variable name="ndungTBao" select='TBaoThueDTu/TBaoThue/NDungTBao' /> -->
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Nghị định 70/2025/NĐ-CP ngày 20 tháng 3 năm 2025 của Bộ trưởng Bộ Tài chính'"/>
<style type="text/css">
table.center {
  margin-left: auto; 
  margin-right: auto;
}
</style>
		<xsl:call-template name="tbaoHeader_107_TB_BSTT">
			<xsl:with-param name="mauTBao" select="'01/TB-BSTT'"/>
			<xsl:with-param name="soTBao" select="$tbThue/So"/>
			<xsl:with-param name="ngayTBao" select="$tbThue/NTBao"/>
		  <xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="motaTBao" select="$tbThue/Ten"/>

		</xsl:call-template>
		<br/>
		
		<div>          Kính gửi: <xsl:value-of select="TBao/DLTBao/TNNT"/>
		</div>
		<div>          Mã số thuế: <xsl:value-of select="TBao/DLTBao/MST"/>
		</div>
		<div>          Địa chỉ nhận thông báo: 
		<xsl:value-of select="TBao/DLTBao/DCNNT"/>.
		</div>
		<div>          Căn cứ quy định của pháp luật thuế hiện hành về 
		 trách nhiệm của người nộp thuế trong việc cung cấp thông tin theo yêu cầu của cơ quan quản lý thuế;
		</div>
		<div>          Để làm rõ các nội dung:
			<xsl:value-of select="TBao/DLTBao/TNNT"/> thuộc diện rủi ro rất cao theo mức độ rủi ro người nộp thuế tại ngày phân tích
			<xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/NPTich,'dd/mm/yyyy')"/>.
		</div>
		<div>          
			<xsl:value-of select="TBao/DLTBao/TCQT"/> đề nghị <xsl:value-of select="TBao/DLTBao/TNNT"/>
			giải trình và bổ sung thông tin, tài liệu theo Phụ lục đính kèm.
		</div>
		<div>          Văn bản giải trình, thông tin, 
		tài liệu bổ sung gửi về cơ quan quản lý thuế <xsl:value-of select="TBao/DLTBao/TCQT"/> 
		trước ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/THGTBSung,'dd')"/> 
					tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/THGTBSung,'mm')"/>
					năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/THGTBSung,'yyyy')"/>.
		</div>
					
		<div>          Nếu có vướng mắc, đề nghị người nộp thuế liên hệ với 
		cơ quan quản lý thuế <xsl:value-of select="TBao/DLTBao/TCQT"/> 
		theo số điện thoại: <xsl:value-of select="TBao/DLTBao/DTCQT"/> 
		địa chỉ: <xsl:value-of select="TBao/DLTBao/DCCQT"/>.
		</div>		
		<div>          <xsl:value-of select="TBao/DLTBao/TCQT"/> 
		thông báo để <xsl:value-of select="TBao/DLTBao/TNNT"/> được biết và thực hiện./.
		</div>
		<br/>
		<div>          <b><i><u>Ghi chú</u></i></b></div>
		<div>          NNT vui lòng truy cập cổng dịch vụ công:
		https://dichvucong.gdt.gov.vn/tthc/ để thực hiện giải trình bổ sung thông tin. 
		</div>
		<div>          Trong trường hợp người nộp thuế cần giải trình bổ sung 
		thông tin trực tiếp. Người nộp thuế vui lòng liên hệ cơ quan Thuế và đến trực tiếp tại cơ quan thuế quản lý để thực hiện 
		giải trình bổ sung thông tin
		</div>
		<br/>
		<table style="page-break-inside: avoid;" width="100%">
		    <tr>
				<td class="align-l">
					<div><b>Nơi nhận:</b></div>
					<div>- Như trên;</div>
					<div>- Lưu VT;</div>
				</td>
				<td width="55%" class="align-c">
					<b>THỦ TRƯỞNG CƠ QUAN QUẢN LÝ THUẾ</b><br/>
					<b>BAN HÀNH THÔNG BÁO</b>
					<br/>
					<i>(Ký, ghi rõ họ tên, đóng dấu)</i>
				</td>
			</tr>
			<tr>
			    <td width="45%">   </td>
				<td class="align-r" colspan="2">
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>			
	</xsl:template>		
</xsl:stylesheet>