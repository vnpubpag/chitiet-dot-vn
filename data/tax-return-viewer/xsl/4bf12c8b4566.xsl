<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="tkhaiHeader-Pluc02-TBVMT-TT80">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table">
				<tr>
					<td style="width:80%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
            </td>
					<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau"/>
                            ) </span>
							</div>
						</div>
					</td>
				</tr>
				<tr>
					<td class="align-c"><b>BẢNG PHÂN BỔ SỐ THUẾ BẢO VỆ MÔI TRƯỜNG PHẢI NỘP ĐỐI VỚI XĂNG DẦU</b> 
					<br/><i>(Kèm theo Tờ khai thuế bảo vệ môi trường mẫu số 01/TBVMT)</i>
					</td>
				</tr>
				
				<tr>
					<td class="mtatentkhai">
						<div style="width:80% ">
							<xsl:value-of select="$ghuchuTK"/>
						</div>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy='M'">
							<b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
                        </xsl:if>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
				<tr>
					<td>
						<br/>
						<table class="ttinnnt_table">
							<tr>
								<td colspan="3">
									<b>[04] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
								</td>
							</tr>
							<tr>
								<td colspan="3">
									<b>[05]</b> Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
								</td>
							</tr>
						</table>
												
					</td>
				</tr>			
			</table>
			<br/>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_Pluc02-TBVMT-TT80">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./.</span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="20%">
					Họ và tên: <br/> <br/>
					Chứng chỉ hành nghề số:
				</td>
				<td colspan="1" width="20%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="35%" style="text-align:center"/>
				</xsl:if>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c"/>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td width="35%"/>
				<td colspan="1" width="30%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
			<div><b><u>Ghi chú:</u></b></div>
			<div><i>1. Cột (4), (5): Khai thông tin  địa bàn cấp huyện, tỉnh nơi doanh nghiệp/ đơn vị phụ thuộc đóng trụ sở.</i></div>
			<br/>
			<div><i>2. Trường hợp Cột (2) là “Tên doanh nghiệp trụ sở chính” thì: Cột (6) điền thông tin “cơ quan thuế tại địa bàn nơi người nộp thuế đóng trụ sở chính” đối với trường hợp người nộp thuế do Cục Thuế Doanh nghiệp lớn quản lý trực tiếp; đối với trường hợp khác thì bỏ trống.</i></div>
			<br/>
			<div><i>3. Cột (10) được xác định bằng (=) Sản lượng của từng mặt hàng xăng dầu do doanh nghiệp/ đơn vị phụ thuộc bán ra thuộc đối tượng phải kê khai, tính thuế BVMT tại cột (9) chia (:) sản lượng tính thuế của từng mặt hàng xăng dầu tương ứng tại chỉ tiêu cột (4) của Tờ khai mẫu số 01/TBVMT có Phụ lục này.</i></div>
			<br/>
			<div><i>4. Cột (11) được xác định bằng (=) tỷ lệ phân bổ (%) của từng mặt hàng xăng dầu tại cột (10) nhân (x) thuế BVMT phải nộp trong kỳ của từng mặt hàng xăng dầu tương ứng tại chỉ tiêu cột (7) của Tờ khai mẫu số 01/TBVMT có Phụ lục này.</i></div>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 80/2021/TT-BTC ngày 29 tháng 9 năm 2021 của Bộ trưởng Bộ Tài chính'"/>
		 <xsl:variable name="ghiChuPL" select="''"/>
	  <!-- Phụ lục 01-2/TBVMT TT80 -->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_2_TBVMT"/>	
		<xsl:variable name="pl02" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_2_TBVMT"/>
			<xsl:call-template name="tkhaiHeader-Pluc02-TBVMT-TT80">
		<xsl:with-param name="mauTKhai" select="'01-2/TBVMT'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BẢNG PHÂN BỔ SỐ THUẾ BẢO VỆ MÔI TRƯỜNG PHẢI NỘP ĐỐI VỚI XĂNG DẦU'"/>
		<xsl:with-param name="ghiChuPL" select="' (Kèm theo Tờ khai thuế bảo vệ môi trường mẫu số 01/TBVMT)'"/>
	  </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
					<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
                      <table class="tkhai_table">
                        <tr>
							<td class="align-c" rowspan="2"><b>STT</b></td>
							<td class="align-c" rowspan="2"><b>Tên doanh nghiệp/đơn vị phụ thuộc</b></td>
							<td class="align-c" rowspan="2"><b>Mã số thuế </b></td>
							<td class="align-c" colspan="2"><b>Địa bàn hoạt động sản suất, kinh doanh</b></td>
							<td class="align-c" rowspan="2"><b>Cơ quan thuế quản lý địa bàn nhận phân bổ</b></td>
							<td class="align-c" rowspan="2"><b>Tên mặt hàng xăng dầu</b></td>
							<td class="align-c" rowspan="2"><b>Đơn vị tính</b></td>
							<td class="align-c" rowspan="2"><b>Sản lượng xăng dầu do doanh nghiệp/ đơn vị phụ thuộc bán ra thuộc đối tượng phải kê khai, tính thuế BVMT</b></td>
							<td class="align-c" rowspan="2"><b>Tỷ lệ phân bổ (%)</b></td>
							<td class="align-c" rowspan="2"><b>Số thuế BVMT phải nộp tại từng tỉnh</b></td>
						</tr>
						 <tr>
						<td class="align-c"><b>Huyện</b></td>
							<td class="align-c"><b>Tỉnh</b></td>
							</tr>
						<tr>
							<td class="align-c"><b>(1)</b></td>
							<td class="align-c"><b>(2)</b></td>
							<td class="align-c"><b>(3)</b></td>
							<td class="align-c"><b>(4)</b></td>
							<td class="align-c"><b>(5)</b></td>
							<td class="align-c"><b>(6)</b></td>
							<td class="align-c"><b>(7)</b></td>
							<td class="align-c"><b>(8)</b></td>
							<td class="align-c"><b>(9)</b></td>
							<td class="align-c"><b>(10)</b></td>
							<td class="align-c"><b>(11)</b></td>
						</tr>
						
						<xsl:for-each select="$pl02/DN_DVPT/CTiet_DN_DVPT">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
							   <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							   <td class="align-l"><b><xsl:value-of select="ct2"/></b></td>
							   <td class="align-l"><b><xsl:value-of select="ct3"/></b></td>
							   <td class="align-c"><b><xsl:value-of select="ct4_ten"/></b></td>
							   <td class="align-c"><b><xsl:value-of select="ct5_ten"/></b></td>
							   <td class="align-c"><b><xsl:value-of select="ct6_ten"/></b></td>
							   <td class="align-l"/>
							   <td class="align-l"/>
							   <td class="align-l"/>
							   <td class="align-l"/>
							   <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(tong)"/></b></td>
						    </tr>
								<xsl:for-each select="CTietHangHoa">
							      <tr>
									<td class="align-l"/>
									<td class="align-l"/>
									<td class="align-l"/>
									<td class="align-l"/>
									<td class="align-l"/>
									<td class="align-l"/>
									<td class="align-l"><xsl:value-of select="ct7_ten"/></td>
									<td class="align-r"><xsl:value-of select="ct8"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct9)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct10)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct11)"/></td>
	         				      </tr>							
							    </xsl:for-each>	
						</xsl:for-each>
						
						<xsl:for-each select="$pl02/TongTheoTinh/CTietTheoTinh">
							<xsl:variable name="currentRows" select="position()"/>
						<tr>
							<td class="align-c"/>
							<td class="align-c" colspan="6"><b>Tổng cộng theo <xsl:value-of select="ct5_ten"/></b></td>
							<td class="align-c">\</td>
							<td class="align-c">\</td>
							<td class="align-c">\</td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(tong)"/></b></td>
						</tr>
							<xsl:for-each select="CTietHangHoa">
							<xsl:variable name="currentRows1" select="position()"/>
							<tr>
								<td class="align-c"/>
								<td class="align-c" colspan="6"><i><xsl:value-of select="ct7_ten"/></i></td>
								<td class="align-c">\</td>
								<td class="align-c">\</td>
								<td class="align-c">\</td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tong)"/></td>
	         				</tr>							
	         		</xsl:for-each>	
					</xsl:for-each>	
					<tr>
							<td class="align-c"/>
							<td class="align-c" colspan="6"><b>TỔNG CỘNG</b></td>
							<td class="align-c">\</td>
							<td class="align-c">\</td>
							<td class="align-c">\</td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl02/TongCong/tong)"/></b></td>
						</tr>
						<xsl:for-each select="$pl02/TongCong/CTietHangHoa">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"/>
								<td class="align-c" colspan="6"><i><xsl:value-of select="ct7_ten"/></i></td>
								<td class="align-c"><i><xsl:value-of select="ct8"/></i></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tongSanLuong)"/></td>
								<td class="align-c">100%</td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tongSoThue)"/></td>
	         				</tr>							
	         		</xsl:for-each>	
					</table>
				</div>

		</div>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
   <div class="ghichu">   
		<xsl:call-template name="tkhaiFooter_Pluc02-TBVMT-TT80"/>
	</div>
<div id="sigDiv"/>
</td>
</tr>
</table>
	</xsl:template>		
</xsl:stylesheet>