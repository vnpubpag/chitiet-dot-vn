<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîỉôûãñõäëïöüÿåæœçđøẵặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎỈÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẴẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tbaoHeader_01_TEM_Pxuat_NhaIn">	
	<xsl:param name="mauTBao"/>
	<xsl:param name="soTBao"/>
	<xsl:param name="ngayTBao"/>
	<xsl:param name="motaTBao"/>
	<xsl:param name="moTaBieuMau"/>
	<table cellpadding="0" cellspacing="0" width="100%">
		<tbody>
			
			<tr>
				<td width="30%">
					<div align="center" style="margin:0; padding:0;">
						BỘ TÀI CHÍNH <br/>
						<b>CỤC THUẾ </b><br/>
						 _______________<br/></div>
						 <div class="align-c">Số: <xsl:value-of select="$soTBao"/>/TB-TĐT
					</div>
				</td>
				<td width="70%">
					<div align="center" style="margin:0; padding:0;">
					<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>
					Độc lập - Tự do - Hạnh phúc</b><br/>
					_______________<br/>
					<i>Hà Nội, ngày <xsl:value-of select="ihtkk:stringDatetime(TBaoThueDTu/TBaoThue/TTinChung/TTinTBaoThue/ngayTBao,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime(TBaoThueDTu/TBaoThue/TTinChung/TTinTBaoThue/ngayTBao,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime(TBaoThueDTu/TBaoThue/TTinChung/TTinTBaoThue/ngayTBao,'yyyy')"/></i>
					</div>
				</td>
			</tr>
			<tr>
				<td colspan="2" align="center">
					<br/><br/>
					<b>THÔNG BÁO</b><br/>
					<b>V/v: Tiếp nhận phiếu xuất Tem điện tử</b>
				</td>
			</tr>
		</tbody>
	</table>
</xsl:template>
    

	<xsl:template match="/">
		<xsl:variable name="tbThue" select="TBaoThueDTu/TBaoThue/TTinChung/TTinTBaoThue"/>
		<xsl:variable name="ttinDaiLyThue" select="TBaoThueDTu/TBaoThue/TTinChung/DaiLyThue"/>
		<xsl:variable name="NNhanTBaoThue" select="TBaoThueDTu/TBaoThue/TTinChung/NNhanTBaoThue"/>
		<xsl:variable name="ndungTBao" select="TBaoThueDTu/TBaoThue/NDungTBao"/>
		<xsl:variable name="moTaBieuMau" select="''"/>
<style type="text/css">
table.center {
  margin-left: auto; 
  margin-right: auto;
}
</style>
		<xsl:call-template name="tbaoHeader_01_TEM_Pxuat_NhaIn">
			<xsl:with-param name="mauTBao" select="'01-01/TB-TĐT'"/>
			<xsl:with-param name="soTBao" select="$tbThue/soTBao"/>
			<xsl:with-param name="ngayTBao" select="$tbThue/ngayTBao"/>
		  <xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="motaTBao" select="$tbThue/tenTBao"/>

		</xsl:call-template>
		<br/>
		
			<div>                                                            <b>Kính gửi: </b> <xsl:value-of select="$NNhanTBaoThue/tenNNhan"/></div>
			<div>                                                            <b>Mã số thuế: </b> <xsl:value-of select="$NNhanTBaoThue/maNNhan"/></div>
				<br/>		
				<xsl:if test="$ndungTBao/trangThai='N'">
						<div>          Căn cứ phiếu xuất tem điện tử của người nộp thuế gửi tới cơ quan thuế lúc<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'hh')"/> giờ <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mi')"/> phút ngày <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'yyyy')"/>.
						Cơ quan thuế thông báo về việc không tiếp nhận dữ liệu tem điện tử của người nộp thuế, cụ thể như sau:</div>
						<div>          - Tên Hồ sơ/Phụ lục: <xsl:value-of select="$ndungTBao/HoSoThue/CTietHoSoThue/tokhai-phuluc"/></div>
						<div>          - Loại hồ sơ: <xsl:value-of select="$ndungTBao/HoSoThue/CTietHoSoThue/loaiToKhai"/></div>
						<div>          - Ngày nộp: <xsl:value-of select="$ndungTBao/HoSoThue/CTietHoSoThue/kyTinhThue"/></div>
						<div>          - Lần nộp: <xsl:value-of select="$ndungTBao/HoSoThue/CTietHoSoThue/lanNop"/></div>
						<div>          - Lý do không tiếp nhận:</div><br/>
						<table class="tkhai_table center">
							<tr>
								<td class="align-c"><b>STT</b></td>
								<td class="align-c"><b>Mô tả lỗi</b></td>
								<td class="align-c"><b>Hướng dẫn xử lý</b></td>
								<td class="align-c"><b>Ghi chú</b></td>
							</tr>
							<tr>
								<td class="align-c">(1)</td>
								<td class="align-c">(2)</td>
								<td class="align-c">(3)</td>
							   <td class="align-c">(4)</td>
							</tr>
							
							 <xsl:for-each select="$ndungTBao/LyDo/CTietLyDo">
												<xsl:variable name="currentRows" select="position()"/>
										<tr>
										  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
										  <td class="align-l"><xsl:value-of select="tenNhomLoi"/> - <xsl:value-of select="tenLoi"/></td>
										  <td class="align-l"><xsl:value-of select="huongDanXuLy"/></td>
										  <td class="align-l"><xsl:value-of select="ghiChu"/></td>
										</tr>
										
										</xsl:for-each>
						</table>	<br/>	
					    <div>          Đề nghị <xsl:value-of select="$NNhanTBaoThue/tenNNhan"/> điều chỉnh và gửi lại phiếu xuất kho tem điện tử theo hướng dẫn nêu trên để được ghi nhận nghĩa vụ nộp hồ sơ khai thuế theo quy định.</div>			
			</xsl:if>	
			
			<xsl:if test="$ndungTBao/trangThai='Y' or $ndungTBao/trangThai='0'">
			            
						<div>          Căn cứ phiếu xuất tem điện tử của người nộp thuế gửi tới cơ quan thuế lúc <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'hh')"/> giờ <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mi')"/> phút ngày <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'yyyy')"/>, cụ thể như sau:</div>
						<div>          - Tên Hồ sơ/Phụ lục: <xsl:value-of select="$ndungTBao/HoSoThue/CTietHoSoThue/tokhai-phuluc"/></div>
						<div>          - Loại hồ sơ: <xsl:value-of select="$ndungTBao/HoSoThue/CTietHoSoThue/loaiToKhai"/></div>
						<div>          - Ngày nộp: <xsl:value-of select="$ndungTBao/HoSoThue/CTietHoSoThue/kyTinhThue"/></div>
						<div>          - Lần nộp: <xsl:value-of select="$ndungTBao/HoSoThue/CTietHoSoThue/lanNop"/></div>
						<div>          - Mã giao dịch điện tử: <xsl:value-of select="$ndungTBao/maGiaoDichDTu"/></div>
						
			</xsl:if>	
						

			 
	
			<div>          Cơ quan thuế thông báo để người nộp thuế biết, thực hiện./.</div><br/>
				<br/>		
        <!-- <table style="page-break-inside: avoid;" width="100%">
		    <tr>
				<td width="50%">
					<div>&#160;&#160;&#160;<b>Nơi nhận:</b></div>
					<div>&#160;&#160;&#160;-<xsl:value-of select="$NNhanTBaoThue/tenNNhan"/></div>
					<div>&#160;&#160;&#160;- Lưu: Cổng thông tin điện tử của TCT.</div>
				</td>
				<td class="align-c">
					<div><b>TỔNG CỤC THUẾ</b></div>
				</td>
			</tr>
			<tr>
			    <td width="50%">&#160;&#160;&#160;</td>
				<td class="align-r" colspan="2">
					<div id="sigDiv" data-ix-endtag="1"/>
				</td>
			</tr>
		</table> -->
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>			
	</xsl:template>		
</xsl:stylesheet>