<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzẩảàèìòùáéíóúýâêîỉôûãñõäëïöüÿåæœçđøẵặằắậầấụờớợựừứệềếễọộồốịỳủơổỗ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZẨẢÀÈÌÒÙÁÉÍÓÚÝÂÊÎỈÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẴẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỄỌỘỒỐỊỲỦƠỔỖ'"/><xsl:template name="tbaoHeader_01_1_TB_NTDT_TT91">	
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
						<div><b>Mẫu số: 01/TB-TNĐT</b>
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
					<!-- <div align="center" style="margin:0; padding:0;">
						BỘ TÀI CHÍNH <br/>
						<b>CỤC THUẾ </b><br/>
						 _______________<br/>
					</div> -->
					<div align="center" style="margin:0; padding:0;">
						<b><xsl:value-of select="TBao/DLTBao/TCQTCTren"/></b><br/>
						<b><xsl:value-of select="TBao/DLTBao/TCQT"/></b><br/>
						 _______________<br/>
					</div> 
					<div class="align-c">Số: <xsl:value-of select="$soTBao"/>
					</div>
				</td>
				<td width="70%">
					<div align="center" style="margin:0; padding:0;">
					<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>
					Độc lập - Tự do - Hạnh phúc</b><br/>
					_______________<br/>
					<i>Hà Nội, ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/NTBao,'dd')"/> 
					tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/NTBao,'mm')"/>
					năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/NTBao,'yyyy')"/></i>
					</div>
				</td>
			</tr>
	<xsl:if test="TBao/DLTBao/TTKhai='Đăng ký/thay đổi thông tin sử dụng hóa đơn điện tử'"> 
		<xsl:if test="TBao/DLTBao/THop='1'">
			<tr>
				<td colspan="2" align="center">
					<br/><br/>
					<b>THÔNG BÁO</b><br/>
				<b>Về việc tiếp nhận tờ khai đăng ký sử dụng hóa đơn điện tử</b>
				</td>
			</tr>
		</xsl:if>
		<xsl:if test="TBao/DLTBao/THop='3'">
			<tr>
				<td colspan="2" align="center">
					<br/><br/><br/>
					<b>THÔNG BÁO</b><br/>
				<b>V/v: Về việc tiếp nhận tờ khai thay đổi thông tin sử dụng hóa đơn điện tử</b>
				</td>
			</tr>
		</xsl:if>
	</xsl:if>
	<xsl:if test="TBao/DLTBao/TTKhai='Tờ khai đăng ký sử dụng hóa đơn điện tử'"> 
		<xsl:if test="TBao/DLTBao/THop='1'">
			<tr>
				<td colspan="2" align="center">
					<br/><br/>
					<b>THÔNG BÁO</b><br/>
				<b>V/v: Về việc tiếp nhận tờ khai đăng ký sử dụng hóa đơn điện tử</b>
				</td>
			</tr>
		</xsl:if>
		<xsl:if test="TBao/DLTBao/THop='3'">
			<tr>
				<td colspan="2" align="center">
					<br/><br/><br/>
					<b>THÔNG BÁO</b><br/>
				<b>V/v: Về việc tiếp nhận tờ khai thay đổi thông tin sử dụng hóa đơn điện tử</b>
				</td>
			</tr>
		</xsl:if>
	</xsl:if>
	<xsl:if test="TBao/DLTBao/TTKhai='Đăng ký/thay đổi thông tin sử dụng chứng từ điện tử'"> 
		<xsl:if test="TBao/DLTBao/THop='1'">
			<tr>
				<td colspan="2" align="center">
					<br/><br/><br/>
					<b>THÔNG BÁO</b><br/>
				<b>V/v: Về việc tiếp nhận tờ khai đăng ký sử dụng chứng từ điện tử</b>
				</td>
			</tr>
		</xsl:if>
		<xsl:if test="TBao/DLTBao/THop='3'">
			<tr>
				<td colspan="2" align="center">
					<br/><br/><br/>
					<b>THÔNG BÁO</b><br/>
				<b>V/v: Về việc tiếp nhận tờ khai thay đổi thông tin sử dụng chứng từ điện tử</b>
				</td>
			</tr>
		</xsl:if>
	</xsl:if>
	<xsl:if test="TBao/DLTBao/TTKhai='Tờ khai đăng ký sử dụng chứng từ điện tử'"> 
		<xsl:if test="TBao/DLTBao/THop='1'">
			<tr>
				<td colspan="2" align="center">
					<br/><br/><br/>
					<b>THÔNG BÁO</b><br/>
				<b>V/v: Về việc tiếp nhận tờ khai đăng ký sử dụng chứng từ điện tử</b>
				</td>
			</tr>
		</xsl:if>
		<xsl:if test="TBao/DLTBao/THop='3'">
			<tr>
				<td colspan="2" align="center">
					<br/><br/><br/>
					<b>THÔNG BÁO</b><br/>
				<b>V/v: Về việc tiếp nhận tờ khai thay đổi thông tin sử dụng chứng từ điện tử</b>
				</td>
			</tr>
		</xsl:if>
	</xsl:if>
		<tr>
			<td colspan="2" align="center"><br/>Kính gửi: 
			   <xsl:value-of select="TBao/DLTBao/TNNT"/>
			 (MST: <xsl:value-of select="TBao/DLTBao/MST"/>)</td>
		</tr>
		</tbody>
	</table>
</xsl:template>
    

	<xsl:template match="/">
		<xsl:variable name="tbThue" select="TBao/DLTBao"/>
		<xsl:variable name="NNhanTBaoThue" select="TBao/DLTBao/TNNT"/>
<!-- 		<xsl:variable name="ndungTBao" select='TBaoThueDTu/TBaoThue/NDungTBao' /> -->
		<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 91/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính'"/>
<style type="text/css">
table.center {
  margin-left: auto; 
  margin-right: auto;
}
</style>
		<xsl:call-template name="tbaoHeader_01_1_TB_NTDT_TT91">
			<xsl:with-param name="mauTBao" select="'01/TB-TNĐT'"/>
			<xsl:with-param name="soTBao" select="$tbThue/So"/>
			<xsl:with-param name="ngayTBao" select="$tbThue/NTBao"/>
		  <xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="motaTBao" select="$tbThue/Ten"/>

		</xsl:call-template>
		<br/>
		
	<xsl:if test="TBao/DLTBao/TTKhai='Đăng ký/thay đổi thông tin sử dụng hóa đơn điện tử'"> 
		<xsl:if test="TBao/DLTBao/THop='1'">

			           <div>          Căn cứ Tờ khai đăng ký sử dụng hóa đơn điện tử - Mẫu số 01/ĐKTĐ-HĐĐT - 
					  Ban hành kèm theo Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính của người nộp thuế (NNT) gửi tới cơ quan thuế
					  lúc <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'hh')"/> 
					  giờ <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'mi')"/> 
					  phút ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'yyyy')"/>
						, cơ quan thuế tiếp nhận Tờ khai đăng ký sử dụng hóa đơn điện tử - Mẫu số 01/ĐKTĐ-HĐĐT - 
					  Ban hành kèm theo Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính của người nộp thuế, cụ thể như sau:
					  </div>
						<div>          - Tên tờ khai: Tờ khai đăng ký sử dụng hóa đơn điện tử</div>
						<div>          - Mã giao dịch điện tử: <xsl:value-of select="TBao/DLTBao/MHSo"/></div>
						<div>          Tờ khai đăng ký sử dụng hóa đơn điện tử của người nộp thuế đã được cơ quan thuế tiếp nhận vào
						lúc <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'hh')"/> 
					  giờ <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'mi')"/> 
					  phút ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'yyyy')"/>
					  . Tờ khai đăng ký sử dụng hóa đơn điện tử của người nộp thuế sẽ được cơ quan thuế tiếp tục kiểm tra.</div>
						<div>          Trong thời gian 01 ngày làm việc kể từ ngày cơ quan thuế tiếp nhận Tờ khai ghi trên thông báo này, cơ quan thuế sẽ trả Thông báo Mẫu 02 ban hành kèm theo Nghị định số 70/NĐ-CP về việc chấp nhận hoặc không chấp nhận đăng ký của NNT, trường hợp không chấp nhận, cơ quan thuế nêu rõ lý do không chấp nhận.</div> 

		</xsl:if>
		<xsl:if test="TBao/DLTBao/THop='3'">
				
				<div>          Căn cứ Tờ khai đăng ký thay đổi thông tin sử dụng hóa đơn điện tử - Mẫu số 01/ĐKTĐ-HĐĐT - 
					  Ban hành kèm theo Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính của người nộp thuế (NNT) gửi tới cơ quan thuế
					  lúc <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'hh')"/> 
					  giờ <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'mi')"/> 
					  phút ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'yyyy')"/>
						, cơ quan thuế tiếp nhận Tờ khai đăng ký thay đổi thông tin sử dụng hóa đơn điện tử - Mẫu số 01/ĐKTĐ-HĐĐT - 
					  Ban hành kèm theo Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính của người nộp thuế, cụ thể như sau:
					  </div>
						<div>          - Tên tờ khai: Tờ khai đăng ký thay đổi thông tin sử dụng hóa đơn điện tử</div>
						<div>          - Mã giao dịch điện tử: <xsl:value-of select="TBao/DLTBao/MHSo"/></div>
						<div>          Tờ khai đăng ký thay đổi thông tin sử dụng hóa đơn điện tử của người nộp thuế đã được cơ quan thuế tiếp nhận vào
						lúc <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'hh')"/> 
					  giờ <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'mi')"/> 
					  phút ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'yyyy')"/>
					  . Tờ khai đăng ký thay đổi thông tin sử dụng hóa đơn điện tử của người nộp thuế sẽ được cơ quan thuế tiếp tục kiểm tra</div>
						<div>          
						Thông báo Mẫu số 01/TB-ĐKĐT ban hành kèm theo Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính về việc chấp nhận hoặc không chấp nhận đăng ký của NNT, trường hợp không chấp nhận, cơ quan thuế nêu rõ lý do không chấp nhận</div> 

		</xsl:if>
	</xsl:if>
	
	<xsl:if test="TBao/DLTBao/TTKhai='Tờ khai đăng ký sử dụng hóa đơn điện tử'"> 
		<xsl:if test="TBao/DLTBao/THop='1'">

			           <div>          Căn cứ Tờ khai đăng ký sử dụng hóa đơn điện tử - Mẫu số 01/ĐKTĐ-HĐĐT - 
					  Ban hành kèm theo Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính của người nộp thuế (NNT) gửi tới cơ quan thuế
					  lúc <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'hh')"/> 
					  giờ <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'mi')"/> 
					  phút ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'yyyy')"/>
						, cơ quan thuế tiếp nhận Tờ khai đăng ký sử dụng hóa đơn điện tử - Mẫu số 01/ĐKTĐ-HĐĐT - 
					  Ban hành kèm theo Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính của người nộp thuế, cụ thể như sau:
					  </div>
						<div>          - Tên tờ khai: Tờ khai đăng ký sử dụng hóa đơn điện tử</div>
						<div>          - Mã giao dịch điện tử: <xsl:value-of select="TBao/DLTBao/MHSo"/></div>
						<div>          Tờ khai đăng ký sử dụng hóa đơn điện tử của người nộp thuế đã được cơ quan thuế tiếp nhận vào
						lúc <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'hh')"/> 
					  giờ <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'mi')"/> 
					  phút ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'yyyy')"/>
					  . Tờ khai đăng ký sử dụng hóa đơn điện tử của người nộp thuế sẽ được cơ quan thuế tiếp tục kiểm tra</div>
						<div>          Trong thời gian 01 ngày làm việc kể từ ngày cơ quan thuế tiếp nhận Tờ khai ghi trên thông báo này, cơ quan thuế sẽ trả Thông báo Mẫu 02 ban hành kèm theo Nghị định số 70/NĐ-CP về việc chấp nhận hoặc không chấp nhận đăng ký của NNT, trường hợp không chấp nhận, cơ quan thuế nêu rõ lý do không chấp nhận.</div> 

		</xsl:if>
		<xsl:if test="TBao/DLTBao/THop='3'">
				
				<div>          Căn cứ Tờ khai đăng ký thay đổi thông tin sử dụng hóa đơn điện tử - Mẫu số 01/ĐKTĐ-HĐĐT - 
					  Ban hành kèm theo Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính của người nộp thuế (NNT) gửi tới cơ quan thuế
					  lúc <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'hh')"/> 
					  giờ <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'mi')"/> 
					  phút ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'yyyy')"/>
						, cơ quan thuế tiếp nhận Tờ khai đăng ký thay đổi thông tin sử dụng hóa đơn điện tử - Mẫu số 01/ĐKTĐ-HĐĐT - 
					  Ban hành kèm theo Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính của người nộp thuế, cụ thể như sau:
					  </div>
						<div>          - Tên tờ khai: Tờ khai đăng ký thay đổi thông tin sử dụng hóa đơn điện tử</div>
						<div>          - Mã giao dịch điện tử: <xsl:value-of select="TBao/DLTBao/MHSo"/></div>
						<div>          Tờ khai đăng ký thay đổi thông tin sử dụng hóa đơn điện tử của người nộp thuế đã được cơ quan thuế tiếp nhận vào
						lúc <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'hh')"/> 
					  giờ <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'mi')"/> 
					  phút ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'yyyy')"/>
					  . Tờ khai đăng ký thay đổi thông tin sử dụng hóa đơn điện tử của người nộp thuế sẽ được cơ quan thuế tiếp tục kiểm tra</div>
						<div>          
						Thông báo Mẫu số 01/TB-ĐKĐT ban hành kèm theo Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính về việc chấp nhận hoặc không chấp nhận đăng ký của NNT, trường hợp không chấp nhận, cơ quan thuế nêu rõ lý do không chấp nhận</div> 

		</xsl:if>
	</xsl:if>
	
	<xsl:if test="TBao/DLTBao/TTKhai='Tờ khai thay đổi thông tin sử dụng hóa đơn điện tử'"> 
		<xsl:if test="TBao/DLTBao/THop='1'">

			           <div>          Căn cứ Tờ khai đăng ký sử dụng hóa đơn điện tử - Mẫu số 01/ĐKTĐ-HĐĐT - 
					  Ban hành kèm theo Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính của người nộp thuế (NNT) gửi tới cơ quan thuế
					  lúc <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'hh')"/> 
					  giờ <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'mi')"/> 
					  phút ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'yyyy')"/>
						, cơ quan thuế tiếp nhận Tờ khai đăng ký sử dụng hóa đơn điện tử - Mẫu số 01/ĐKTĐ-HĐĐT - 
					  Ban hành kèm theo Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính của người nộp thuế, cụ thể như sau:
					  </div>
						<div>          - Tên tờ khai: Tờ khai đăng ký sử dụng hóa đơn điện tử</div>
						<div>          - Mã giao dịch điện tử: <xsl:value-of select="TBao/DLTBao/MHSo"/></div>
						<div>          Tờ khai đăng ký sử dụng hóa đơn điện tử của người nộp thuế đã được cơ quan thuế tiếp nhận vào
						lúc <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'hh')"/> 
					  giờ <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'mi')"/> 
					  phút ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'yyyy')"/>
					  . Tờ khai đăng ký sử dụng hóa đơn điện tử của người nộp thuế sẽ được cơ quan thuế tiếp tục kiểm tra</div>
						<div>          Trong thời gian 01 ngày làm việc kể từ ngày cơ quan thuế tiếp nhận Tờ khai ghi trên thông báo này, cơ quan thuế sẽ trả Thông báo Mẫu 02 ban hành kèm theo Nghị định số 70/NĐ-CP về việc chấp nhận hoặc không chấp nhận đăng ký của NNT, trường hợp không chấp nhận, cơ quan thuế nêu rõ lý do không chấp nhận.</div> 

		</xsl:if>
		<xsl:if test="TBao/DLTBao/THop='3'">
				
				<div>          Căn cứ Tờ khai đăng ký thay đổi thông tin sử dụng hóa đơn điện tử - Mẫu số 01/ĐKTĐ-HĐĐT - 
					  Ban hành kèm theo Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính của người nộp thuế (NNT) gửi tới cơ quan thuế
					  lúc <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'hh')"/> 
					  giờ <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'mi')"/> 
					  phút ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'yyyy')"/>
						, cơ quan thuế tiếp nhận Tờ khai đăng ký thay đổi thông tin sử dụng hóa đơn điện tử - Mẫu số 01/ĐKTĐ-HĐĐT - 
					  Ban hành kèm theo Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính của người nộp thuế, cụ thể như sau:
					  </div>
						<div>          - Tên tờ khai: Tờ khai đăng ký thay đổi thông tin sử dụng hóa đơn điện tử</div>
						<div>          - Mã giao dịch điện tử: <xsl:value-of select="TBao/DLTBao/MHSo"/></div>
						<div>          Tờ khai đăng ký thay đổi thông tin sử dụng hóa đơn điện tử của người nộp thuế đã được cơ quan thuế tiếp nhận vào
						lúc <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'hh')"/> 
					  giờ <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'mi')"/> 
					  phút ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'yyyy')"/>
					  . Tờ khai đăng ký thay đổi thông tin sử dụng hóa đơn điện tử của người nộp thuế sẽ được cơ quan thuế tiếp tục kiểm tra</div>
						<div>          
						Thông báo Mẫu số 01/TB-ĐKĐT ban hành kèm theo Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính về việc chấp nhận hoặc không chấp nhận đăng ký của NNT, trường hợp không chấp nhận, cơ quan thuế nêu rõ lý do không chấp nhận</div> 

		</xsl:if>
	</xsl:if>
	
	<xsl:if test="TBao/DLTBao/TTKhai='Đăng ký/thay đổi thông tin sử dụng chứng từ điện tử'">
		<xsl:if test="TBao/DLTBao/THop='1'">

			           <div>          Căn cứ Tờ khai đăng ký sử dụng chứng từ điện tử - Mẫu số 01/ĐKTĐ-CTĐT - 
					  Ban hành kèm theo Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính của người nộp thuế (NNT) gửi tới cơ quan thuế
					  lúc <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'hh')"/> 
					  giờ <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'mi')"/> 
					  phút ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'yyyy')"/>, cơ quan thuế tiếp nhận Tờ khai đăng ký sử dụng chứng từ điện tử - Mẫu số 01/ĐKTĐ-CTĐT - 
					  Ban hành kèm theo Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính của người nộp thuế, cụ thể như sau:
					  </div>
						<div>          - Tên tờ khai: Tờ khai đăng ký sử dụng chứng từ điện tử</div>
						<div>          - Mã giao dịch điện tử: <xsl:value-of select="TBao/DLTBao/MHSo"/></div>
						<div>          Tờ khai đăng ký sử dụng chứng từ điện tử của người nộp thuế đã được cơ quan thuế tiếp nhận vào
						lúc <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'hh')"/> 
					  giờ <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'mi')"/> 
					  phút ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'yyyy')"/>. Tờ khai đăng ký sử dụng chứng từ điện tử của người nộp thuế sẽ được cơ quan thuế tiếp tục kiểm tra.</div>	
                      <div>          Trong thời gian 01 ngày làm việc kể từ ngày cơ quan thuế tiếp nhận Tờ khai ghi trên thông báo này, cơ quan thuế sẽ trả Thông báo về việc chấp nhận hoặc không chấp nhận đăng ký của NNT, trường hợp không chấp nhận, cơ quan thuế nêu rõ lý do không chấp nhận.</div>					  
		</xsl:if>
		<xsl:if test="TBao/DLTBao/THop='3'">
				
				<div>          Căn cứ Tờ khai đăng ký thay đổi thông tin sử dụng chứng từ điện tử - Mẫu số 01/ĐKTĐ-CTĐT - 
					  Ban hành kèm theo Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính người nộp thuế (NNT) gửi tới cơ quan thuế
					  lúc <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'hh')"/> 
					  giờ <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'mi')"/> 
					  phút ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'yyyy')"/>, cơ quan thuế tiếp nhận Tờ khai đăng ký thay đổi thông tin sử dụng chứng từ điện tử - Mẫu số 01/ĐKTĐ-CTĐT - 
					  Ban hành kèm theo Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính của người nộp thuế, cụ thể như sau:
					  </div>
						<div>          - Tên tờ khai: Tờ khai đăng ký thay đổi thông tin sử dụng chứng từ điện tử</div>
						<div>          - Mã giao dịch điện tử: <xsl:value-of select="TBao/DLTBao/MHSo"/></div>
						<div>          Tờ khai đăng ký thay đổi thông tin sử dụng chứng từ điện tử của người nộp thuế đã được cơ quan thuế tiếp nhận vào
						lúc <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'hh')"/> 
					  giờ <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'mi')"/> 
					  phút ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'yyyy')"/>. Tờ khai đăng ký thay đổi thông tin sử dụng chứng từ điện tử của người nộp thuế sẽ được cơ quan thuế tiếp tục kiểm tra.</div>
                      <div>          Cơ quan thuế sẽ trả Thông báo Mẫu số 01/TB-ĐKĐT Ban hành kèm theo Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính về việc chấp nhận hoặc không chấp nhận đăng ký của NNT, trường hợp không chấp nhận, cơ quan thuế nêu rõ lý do không chấp nhận.</div>					  
		</xsl:if>
	</xsl:if>
	
	<xsl:if test="TBao/DLTBao/TTKhai='Đăng ký sử dụng chứng từ điện tử'">
		<xsl:if test="TBao/DLTBao/THop='1'">

			           <div>          Căn cứ Tờ khai đăng ký sử dụng chứng từ điện tử - Mẫu số 01/ĐKTĐ-CTĐT - 
					  Ban hành kèm theo Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính của người nộp thuế (NNT) gửi tới cơ quan thuế
					  lúc <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'hh')"/> 
					  giờ <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'mi')"/> 
					  phút ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'yyyy')"/>, cơ quan thuế tiếp nhận Tờ khai đăng ký sử dụng chứng từ điện tử - Mẫu số 01/ĐKTĐ-CTĐT - 
					  Ban hành kèm theo Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính của người nộp thuế, cụ thể như sau:
					  </div>
						<div>          - Tên tờ khai: Tờ khai đăng ký sử dụng chứng từ điện tử</div>
						<div>          - Mã giao dịch điện tử: <xsl:value-of select="TBao/DLTBao/MHSo"/></div>
						<div>          Tờ khai đăng ký sử dụng chứng từ điện tử của người nộp thuế đã được cơ quan thuế tiếp nhận vào
						lúc <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'hh')"/> 
					  giờ <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'mi')"/> 
					  phút ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'yyyy')"/>. Tờ khai đăng ký sử dụng chứng từ điện tử của người nộp thuế sẽ được cơ quan thuế tiếp tục kiểm tra.</div>	
                      <div>          Trong thời gian 01 ngày làm việc kể từ ngày cơ quan thuế tiếp nhận Tờ khai ghi trên thông báo này, cơ quan thuế sẽ trả Thông báo về việc chấp nhận hoặc không chấp nhận đăng ký của NNT, trường hợp không chấp nhận, cơ quan thuế nêu rõ lý do không chấp nhận.</div>					  
		</xsl:if>
		<xsl:if test="TBao/DLTBao/THop='3'">
				
				<div>          Căn cứ Tờ khai đăng ký thay đổi thông tin sử dụng chứng từ điện tử - Mẫu số 01/ĐKTĐ-CTĐT - 
					  Ban hành kèm theo Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính người nộp thuế (NNT) gửi tới cơ quan thuế
					  lúc <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'hh')"/> 
					  giờ <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'mi')"/> 
					  phút ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'yyyy')"/>, cơ quan thuế tiếp nhận Tờ khai đăng ký thay đổi thông tin sử dụng chứng từ điện tử - Mẫu số 01/ĐKTĐ-CTĐT - 
					  Ban hành kèm theo Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính của người nộp thuế, cụ thể như sau:
					  </div>
						<div>          - Tên tờ khai: Tờ khai đăng ký thay đổi thông tin sử dụng chứng từ điện tử</div>
						<div>          - Mã giao dịch điện tử: <xsl:value-of select="TBao/DLTBao/MHSo"/></div>
						<div>          Tờ khai đăng ký thay đổi thông tin sử dụng chứng từ điện tử của người nộp thuế đã được cơ quan thuế tiếp nhận vào
						lúc <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'hh')"/> 
					  giờ <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'mi')"/> 
					  phút ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'yyyy')"/>. Tờ khai đăng ký thay đổi thông tin sử dụng chứng từ điện tử của người nộp thuế sẽ được cơ quan thuế tiếp tục kiểm tra.</div>
                      <div>          Cơ quan thuế sẽ trả Thông báo Mẫu số 01/TB-ĐKĐT Ban hành kèm theo Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính về việc chấp nhận hoặc không chấp nhận đăng ký của NNT, trường hợp không chấp nhận, cơ quan thuế nêu rõ lý do không chấp nhận.</div>					  
		</xsl:if>
	</xsl:if>

	<xsl:if test="TBao/DLTBao/TTKhai='Đăng ký thay đổi thông tin sử dụng chứng từ điện tử'">
		<xsl:if test="TBao/DLTBao/THop='1'">

			           <div>          Căn cứ Tờ khai đăng ký sử dụng chứng từ điện tử - Mẫu số 01/ĐKTĐ-CTĐT - 
					  Ban hành kèm theo Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính của người nộp thuế (NNT) gửi tới cơ quan thuế
					  lúc <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'hh')"/> 
					  giờ <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'mi')"/> 
					  phút ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'yyyy')"/>, cơ quan thuế tiếp nhận Tờ khai đăng ký sử dụng chứng từ điện tử - Mẫu số 01/ĐKTĐ-CTĐT - 
					  Ban hành kèm theo Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính của người nộp thuế, cụ thể như sau:
					  </div>
						<div>          - Tên tờ khai: Tờ khai đăng ký sử dụng chứng từ điện tử</div>
						<div>          - Mã giao dịch điện tử: <xsl:value-of select="TBao/DLTBao/MHSo"/></div>
						<div>          Tờ khai đăng ký sử dụng chứng từ điện tử của người nộp thuế đã được cơ quan thuế tiếp nhận vào
						lúc <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'hh')"/> 
					  giờ <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'mi')"/> 
					  phút ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'yyyy')"/>. Tờ khai đăng ký sử dụng chứng từ điện tử của người nộp thuế sẽ được cơ quan thuế tiếp tục kiểm tra.</div>	
                      <div>          Trong thời gian 01 ngày làm việc kể từ ngày cơ quan thuế tiếp nhận Tờ khai ghi trên thông báo này, cơ quan thuế sẽ trả Thông báo về việc chấp nhận hoặc không chấp nhận đăng ký của NNT, trường hợp không chấp nhận, cơ quan thuế nêu rõ lý do không chấp nhận.</div>					  
		</xsl:if>
		<xsl:if test="TBao/DLTBao/THop='3'">
				
				<div>          Căn cứ Tờ khai đăng ký thay đổi thông tin sử dụng chứng từ điện tử - Mẫu số 01/ĐKTĐ-CTĐT - 
					  Ban hành kèm theo Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính người nộp thuế (NNT) gửi tới cơ quan thuế
					  lúc <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'hh')"/> 
					  giờ <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'mi')"/> 
					  phút ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGGui,'yyyy')"/>, cơ quan thuế tiếp nhận Tờ khai đăng ký thay đổi thông tin sử dụng chứng từ điện tử - Mẫu số 01/ĐKTĐ-CTĐT - 
					  Ban hành kèm theo Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính của người nộp thuế, cụ thể như sau:
					  </div>
						<div>          - Tên tờ khai: Tờ khai đăng ký thay đổi thông tin sử dụng chứng từ điện tử</div>
						<div>          - Mã giao dịch điện tử: <xsl:value-of select="TBao/DLTBao/MHSo"/></div>
						<div>          Tờ khai đăng ký thay đổi thông tin sử dụng chứng từ điện tử của người nộp thuế đã được cơ quan thuế tiếp nhận vào
						lúc <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'hh')"/> 
					  giờ <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'mi')"/> 
					  phút ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/TGNhan,'yyyy')"/>. Tờ khai đăng ký thay đổi thông tin sử dụng chứng từ điện tử của người nộp thuế sẽ được cơ quan thuế tiếp tục kiểm tra.</div>
                      <div>          Cơ quan thuế sẽ trả Thông báo Mẫu số 01/TB-ĐKĐT Ban hành kèm theo Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính về việc chấp nhận hoặc không chấp nhận đăng ký của NNT, trường hợp không chấp nhận, cơ quan thuế nêu rõ lý do không chấp nhận.</div>					  
		</xsl:if>
	</xsl:if>
			<div>          Trường hợp NNT/Quý đơn vị cần biết thêm thông tin chi tiết, xin vui lòng liên hệ với <xsl:value-of select="TBao/DLTBao/DMXLy"/> để được hỗ trợ.</div> 
	
			<div>          Cơ quan thuế thông báo để người nộp thuế <!-- <xsl:value-of select="$NNhanTBaoThue/tenNNhan"/> --> biết và thực hiện./.</div><br/>		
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