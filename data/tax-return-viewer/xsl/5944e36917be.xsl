<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzẩảàèìòùáéíóúýâêîỉôûãñõäëïöüÿåæœçđøẵặằắậầấụờớợựừứệềếễọộồốịỳủơổỗ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZẨẢÀÈÌÒÙÁÉÍÓÚÝÂÊÎỈÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẴẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỄỌỘỒỐỊỲỦƠỔỖ'"/><xsl:template name="tbaoHeader_108_TB_NSD">	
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
						<div>Mẫu số: <b>01/TB-NSD</b>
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
						BỘ TÀI CHÍNH <br/>
						<b>CỤC THUẾ </b><br/>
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
					<b>THÔNG BÁO</b><br/>
					<b>Về việc ngừng sử dụng hóa đơn</b>
					</td>
				</tr>
	<br/>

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
		<xsl:call-template name="tbaoHeader_108_TB_NSD">
			<xsl:with-param name="mauTBao" select="'01/TB-TNĐT'"/>
			<xsl:with-param name="soTBao" select="$tbThue/So"/>
			<xsl:with-param name="ngayTBao" select="$tbThue/NTBao"/>
		  <xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="motaTBao" select="$tbThue/Ten"/>

		</xsl:call-template>
		<br/>
		
			<div>          Căn cứ Luật Quản lý thuế ngày 13/6/2019;</div>
			<div>          Căn cứ Điểm c, Khoản 12, Điều 1 Nghị định số 70/2025/NĐ-CP ngày 20/3/2025 của Chính phủ sửa đổi, bổ sung một số điều của Nghị định số 123/2020/NĐ-CP quy định về hóa đơn, chứng từ;</div>
			<div>          Căn cứ tờ khai 01/ĐKTĐ-HĐĐT của <xsl:value-of select="TBao/DLTBao/TNNT"/>
			có MST <xsl:value-of select="TBao/DLTBao/MST"/> lập ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/STBao/NTBao,'dd')"/> 
					tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/STBao/NTBao,'mm')"/>
					năm <xsl:value-of select="ihtkk:stringDatetime(TBao/STBao/NTBao,'yyyy')"/> 
					có mã hồ sơ <xsl:value-of select="TBao/STBao/So"/> thuộc trường hợp tại Điểm c Khoản 12 Điều 1 Nghị định số 70/2025/NĐ-CP ngày 20/3/2025, Cơ quan Thuế thông báo:</div>
			<div>          Cục thuế thông báo về việc tạm ngừng sử dụng hóa đơn điện tử với <xsl:value-of select="TBao/DLTBao/TNNT"/></div>
			<div>          Mã số thuế:  <xsl:value-of select="TBao/DLTBao/MST"/></div>
			<div>          Địa chỉ trụ sở kinh doanh:  <xsl:value-of select="TBao/DLTBao/DChi"/></div>
			<div>          Lý do thông báo ngừng sử dụng hóa đơn điện tử/hóa đơn điện tử khởi tạo từ máy tính tiền:</div>
			<div>          
				<table class="tkhai_table">
				<xsl:for-each select="TBao/DLTBao/DSLDo/LDo">
									<xsl:variable name="currentRows1" select="position()"/>
								<tr>
									<td class="align-c"><xsl:value-of select="$currentRows1"/></td>
								  <td class="align-l"><xsl:value-of select="LDo"/></td>
								 </tr>
				</xsl:for-each>
				</table>
			</div>
			<div>          </div>
			<div>          Thông báo ngừng sử dụng hóa đơn điện tử/hóa đơn điện tử khởi tạo từ máy tính tiền có hiệu lực kể từ 
			0 giờ 0 phút 0 giây ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/STBao/NTBao,'dd')"/> 
					tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/STBao/NTBao,'mm')"/>
					năm <xsl:value-of select="ihtkk:stringDatetime(TBao/STBao/NTBao,'yyyy')"/>  
					đối với tổ chức cung cấp dịch vụ <xsl:value-of select="TBao/DLTBao/TNNT"/>
			có MST <xsl:value-of select="TBao/DLTBao/MST"/>.</div>
			<div>          Người nộp thuế sử dụng hóa đơn điện tử/hóa đơn điện tử khởi tạo từ máy tính tiền kể từ thời điểm thông báo ngừng sử dụng hóa đơn có hiệu lực thi hành thì được coi là sử dụng hóa đơn không hợp pháp theo quy định tại Điều 4 Nghị định số 125/2020/NĐ-CP ngày 19/10/2020 của Chính phủ quy định xử phạt vi phạm hành chính về thuế, hóa đơn hoặc các văn bản sửa đổi, bổ sung (nếu có).</div>
			
		<table style="page-break-inside: avoid;" width="100%">
		    <tr>
				<td class="align-c">
					<div><b/></div>
				</td>
				<td width="35%" class="align-c">
					<b>CƠ QUAN THUẾ</b><br/>
					<b>THỦ TRƯỞNG CƠ QUAN THUẾ</b>
					<br/>
					<i>(Chữ ký số)</i>
				</td>
			</tr>
			<tr>
			    <td width="50%">   </td>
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