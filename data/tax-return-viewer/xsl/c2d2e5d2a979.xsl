<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzẩảàèìòùáéíóúýâêîỉôûãñõäëïöüÿåæœçđøẵặằắậầấụờớợựừứệềếễọộồốịỳủơổỗ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZẨẢÀÈÌÒÙÁÉÍÓÚÝÂÊÎỈÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẴẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỄỌỘỒỐỊỲỦƠỔỖ'"/><xsl:template name="tbaoHeader_01_1TDT_02QTT">	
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
					<div class="bieu_mau_div" style="width: 30%; float: right;">
						<div>Mẫu số: <b>
								<xsl:value-of select="$mauTBao"/>
							</b>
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
					<br/><br/><br/>
					<b>THÔNG BÁO</b><br/>
					<b>V/v: Tiếp nhận hồ sơ khai thuế điện tử; hồ sơ đề nghị hoàn thuế</b>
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
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 19/2021/TT-BTC ngày 18/3/2021 của Bộ trưởng Bộ Tài chính'"/>
<style type="text/css">
table.center {
  margin-left: auto; 
  margin-right: auto;
}
</style>
		<xsl:call-template name="tbaoHeader_01_1TDT_02QTT">
			<xsl:with-param name="mauTBao" select="'01-01/TB-TĐT'"/>
			<xsl:with-param name="soTBao" select="$tbThue/soTBao"/>
			<xsl:with-param name="ngayTBao" select="$tbThue/ngayTBao"/>
		  <xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="motaTBao" select="$tbThue/tenTBao"/>

		</xsl:call-template>
		<br/>
		
			<div>          Căn cứ quy định tại Luật Quản lý thuế ngày 13/6/2019;</div>
			<div>          Căn cứ quy định tại Thông tư số 19/2021/TT-BTC ngày 18/3/2021 của Bộ trưởng Bộ Tài chính hướng dẫn giao dịch điện tử trong lĩnh vực thuế.</div>
						
				<xsl:if test="$ndungTBao/trangThai='N'">
						<div>          Căn cứ hồ sơ khai thuế/BCTC/BCAC của <xsl:value-of select="$NNhanTBaoThue/tenNNhan"/>
						<xsl:if test="$ttinDaiLyThue/tenDLT !=''">
						do <xsl:value-of select="$ttinDaiLyThue/tenDLT"/>
						</xsl:if>
						gửi tới cơ quan thuế lúc <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'hh')"/> giờ <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mi')"/> phút ngày <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'yyyy')"/>
						. Cơ quan thuế thông báo về việc không tiếp nhận hồ sơ khai thuế/BCTC/BCAC của người nộp thuế, cụ thể như sau:</div>
						<div>          - Tên tờ khai/Phụ lục: <xsl:value-of select="$ndungTBao/HoSoThue/CTietHoSoThue/tokhai-phuluc"/></div>
						          - Loại tờ khai:  <xsl:value-of select="$ndungTBao/HoSoThue/CTietHoSoThue/loaiToKhai"/>
						<div>          - Kỳ tính thuế: <xsl:value-of select="$ndungTBao/HoSoThue/CTietHoSoThue/kyTinhThue"/></div>
						<div>          - Lần nộp hoặc lần bổ sung: <xsl:value-of select="$ndungTBao/HoSoThue/CTietHoSoThue/lanNop"/></div>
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
					    <div>          Đề nghị <xsl:value-of select="$NNhanTBaoThue/tenNNhan"/> điều chỉnh và gửi lại hồ sơ khai thuế/BCTC/BCAC theo hướng dẫn nêu trên để được ghi nhận nghĩa vụ nộp hồ sơ khai thuế theo quy định.</div>			
			</xsl:if>	
			
			<xsl:if test="$ndungTBao/trangThai='Y' or $ndungTBao/trangThai='0'">
			            
						<div>          Căn cứ hồ sơ khai thuế/BCTC/BCAC của <xsl:value-of select="$NNhanTBaoThue/tenNNhan"/>
						<xsl:if test="$ttinDaiLyThue/tenDLT !=''">
						do <xsl:value-of select="$ttinDaiLyThue/tenDLT"/>
						</xsl:if>
						gửi tới cơ quan thuế lúc <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'hh')"/> giờ <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mi')"/> phút ngày <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'yyyy')"/>, cụ thể như sau:</div>
						<div>          - Tên tờ khai/Phụ lục: <xsl:value-of select="$ndungTBao/HoSoThue/CTietHoSoThue/tokhai-phuluc"/>; Đề nghị hoàn thuế tại hồ sơ quyết toán thuế thu nhập cá nhân</div>
						<div>          - Loại tờ khai: <!--<xsl:value-of select="$ndungTBao/HoSoThue/CTietHoSoThue/loaiToKhai"/>-->
						<xsl:if test="$ndungTBao/HoSoThue/CTietHoSoThue/loaiToKhai='C'">Chính thức
						</xsl:if>
						<xsl:if test="$ndungTBao/HoSoThue/CTietHoSoThue/loaiToKhai='B'">Bổ sung
						</xsl:if> </div>
						<div>          - Kỳ tính thuế: <xsl:value-of select="$ndungTBao/HoSoThue/CTietHoSoThue/kyTinhThue"/></div>
						<div>          - Lần nộp hoặc lần bổ sung: <xsl:value-of select="$ndungTBao/HoSoThue/CTietHoSoThue/lanNop"/></div>
						<div>          - Mã giao dịch điện tử: <xsl:value-of select="$ndungTBao/maGiaoDichDTu"/></div>
						<div>          Hồ sơ khai thuế, hồ sơ đề nghị hoàn thuế  của người nộp thuế đã được cơ quan thuế tiếp nhận vào lúc <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'hh')"/> giờ <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mi')"/> phút ngày <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'yyyy')"/></div>
						<div>          Hồ sơ khai thuế, hồ sơ đề nghị hoàn thuế của NNT sẽ được cơ quan thuế tiếp tục kiểm tra và được giải quyết trong thời gian chậm nhất là 06 (sáu) ngày làm việc kể từ ngày cơ quan thuế tiếp nhận hồ sơ của người nộp thuế ghi trên Thông báo này.</div>
			</xsl:if>	
						

			<div>          Nếu có vướng mắc, xin vui lòng truy cập theo đường dẫn https://thuedientu.gdt.gov.vn hoặc liên hệ với cơ quan thuế nơi nộp hồ sơ để được hỗ trợ.</div> 
	
			<div>          Cơ quan thuế thông báo để <xsl:value-of select="$NNhanTBaoThue/tenNNhan"/> biết và thực hiện./.</div><br/>
				<div>          Mã hồ sơ tra cứu trên Cổng dịch vụ công quốc gia: <xsl:value-of select="$ndungTBao/maDVC"/></div><br/>		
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