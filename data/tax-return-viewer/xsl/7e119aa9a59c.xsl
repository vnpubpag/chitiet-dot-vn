<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="BieuNguDatNuoc">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="ttkthue_"/>
		<xsl:param name="ghuchuTK_"/>
		<tr>
			<td style="width:80%;text-align:center">
				<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
				<br/>-------------------------
            </td>
			<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
				<div class="bieu_mau_div">
					<div>Mẫu số: <b>
							<xsl:value-of select="$mauTKhai_"/>
						</b>
						<br/>
						<span class="mtatentkhai" style="font-size:9pt">(<xsl:value-of select="$moTaBieuMau_"/>) </span>
					</div>
				</div>
			</td>
		</tr>
		<tr>
			<td class="tentkhai">
				<xsl:value-of select="translate($ttkthue_/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
			</td>
		</tr>
		<tr>
			<td class="mtatentkhai">
				<div style="width:80% ">
					<xsl:value-of select="$ghuchuTK_"/>
				</div>
			</td>
			<td/>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_01_CNKD_TCKT">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguDatNuoc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template>
				<!-- <tr>
					<td class="align-c">
						<b>[01] Kỳ tính thuế: </b>
						<xsl:if test="$kieuKy='M'"> 
							<xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/><br/>
						</xsl:if>
						<xsl:if test="$kieuKy='Q'">Quý
							<xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/><br/>
						</xsl:if>	
					</td>	
				</tr> -->
		 <!-- 	<tr>
			 <div>[<xsl:if test="$tkchinh/doanhThuTren50Ty='true' or $tkchinh/doanhThuTren50Ty='1'">x</xsl:if>] <lable>  Doanh thu trên 3 tỷ đồng</lable></div>
			 </tr>-->
			 
				<tr>
					<td class="align-l">
						 <div><xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/ThongTinKeKhai/DoiTuong/hopTacKD='true' or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/ThongTinKeKhai/DoiTuong/hopTacKD= '1'">
							[X] </xsl:if> Tổ chức khai thuế thay, nộp thuế thay cá nhân hợp tác kinh doanh với tổ chức</div>
							</td>
                   	 </tr> 
                   	 <tr>
					<td class="align-l">
						 <div><xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/ThongTinKeKhai/DoiTuong/batDongSan='true' or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/ThongTinKeKhai/DoiTuong/batDongSan= '1'">
							[X] </xsl:if> Tổ chức khai thuế thay, nộp thuế thay cho cá nhân cho thuê bất động sản</div>
							</td>
                   	 </tr> 
   
				<tr>
				   <td class="align-c">
					<b>[01]</b> Kỳ tính thuế:
				  	<!-- <xsl:if test="$kieuKy='Y'"> [01e]<xsl:value-of select= "ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
						
					</xsl:if> -->
				
					<xsl:if test="$kieuKy='Q'">[01b] <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
							<!--(Từ tháng: <xsl:value-of select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuThang"/> 	
              &#160;	
             	
             &#160; Đến tháng <xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/KyKKhaiThue/kyKKhaiDenThang"/>) -->

					</xsl:if>
					
					
						<xsl:if test="$kieuKy='M'"> [01a] <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>  <br/>
						</xsl:if>
						<xsl:if test="$kieuKy='D'"> [01c] Lần phát sinh <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>  <br/>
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
			</table>
			<table class="ttinnnt_table" width="100%">
				<tr>
					<td colspan="3">
						<b>[04] Tổ chức khai, nộp thuế thay theo pháp luật quản lý thuế: </b><xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[04.1]</b> Mã số thuế:
							<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[04.2]</b> Điện thoại: 
							<xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>        
					
					<b>[04.3]</b> Email:
							<xsl:value-of select="$ttkthue/NNT/emailNNT"/>
					
					</td>
				</tr>
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="3">
							<b>[05] Tên đại lý thuế (nếu có): </b>
								<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[05.1]</b> Mã số thuế:
								<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					
				</xsl:if>
				<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td colspan="3">
							<b>[05] Tên đại lý thuế (nếu có): </b>
						</td>
					</tr>
					<tr>
						<td colspan="3">
				           <b>[05.1]</b> Mã số thuế:
						</td>
					</tr>
					
				</xsl:if>
				
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_01TCKT_HKD">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<br/><span>Tôi cam đoan những nội dung kê khai trên là đúng và chịu trách nhiệm trước pháp luật về những nội dung đã khai./.</span>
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
			<div><i>- Trường hợp tổ chức khai thay cá nhân hợp tác kinh doanh thuộc trường hợp kê khai, nộp thuế GTGT theo tháng thì chọn kỳ tính thuế của tháng có phát sinh thanh toán tiền cho cá nhân.</i></div>
			<div><i>- Trường hợp tổ chức khai thay cá nhân hợp tác kinh doanh thuộc trường hợp kê khai, nộp thuế GTGT theo quý thì chọn kỳ tính thuế của quý có phát sinh thanh toán tiền cho cá nhân.</i></div>
			<div><i>- Trường hợp tổ chức khai thay cá nhân cho thuê bất động sản thì thời hạn khai thuế xác định theo kỳ thanh toán. Trường hợp có nhiều kỳ thanh toán trong tháng thì khai theo tháng.</i></div>
			<div><i>- Chỉ tiêu [01c]: áp dụng cho trường hợp tổ chức khai thuế thay, nộp thuế thay cho cá nhân cho thuê bất động sản khai thuế lần phát sinh theo kỳ thanh toán trên hợp đồng.</i></div>
			<div><i>- Trường hợp tổ chức khai thuế thay, nộp thuế thay cá nhân hợp tác kinh doanh thì sử dụng mã số thuế nộp thay được cấp theo quy định tại Thông tư về đăng ký thuế và hồ sơ khai thuế nộp tại cơ quan thuế quản lý tổ chức khai thuế thay, nộp thuế thay.</i></div>
			<div><i>- Trường hợp tổ chức khai thuế thay, nộp thuế thay cho cá nhân cho thuê bất động sản thì sử dụng mã số thuế của tổ chức khai thuế thay, nộp thuế thay và hồ sơ khai thuế được nộp tại cơ quan thuế nơi có bất động sản cho thuê.</i></div>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 18/2026/TT-BTC ngày 05/3/2026 của Bộ trưởng Bộ Tài chính'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
		 <xsl:call-template name="tkhaiHeader_01_CNKD_TCKT">
		<xsl:with-param name="mauTKhai" select="'01/TCKT'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="'(Áp dụng đối với tổ chức khai thuế thay, nộp thuế thay cá nhân hợp tác kinh doanh với tổ chức; tổ chức khai thuế thay, nộp thuế thay cho cá nhân cho thuê bất động sản)'"/>
	 </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
			
							<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
						        <table class="tkhai_table">
									<tr>
										<td class="align-c"><b>STT</b></td>
										<td class="align-c"><b>Chỉ tiêu</b></td>
										<td class="align-c"><b>Mã chỉ tiêu</b></td>
										<td class="align-c"><b>Số tiền</b></td>
									</tr>
									<tr>
										<td class="align-c"><b>I</b></td> 
										<td><b>Khai thuế thay cá nhân hợp tác kinh doanh</b></td>
										<td class="align-c">[06]</td>
										<td/>
									</tr>
									<tr>
										<td class="align-c">1</td>
										<td>Tổng doanh thu phát sinh trong kỳ</td>
										<td class="align-c">[07]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThongTinKeKhai/ct7)"/></td>
									</tr>
									<tr>
										<td class="align-c">2</td>
										<td>Tổng số thuế TNCN phải nộp </td>
										<td class="align-c">[08]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThongTinKeKhai/ct8)"/></td>
									</tr>
																		<tr>
										<td class="align-c"><b>II</b></td> 
										<td><b>Khai thuế thay cá nhân cho thuê bất động sản </b></td>
										<td class="align-c">[09]</td>
										<td/>
									</tr>
									<tr>
										<td class="align-c">1</td>
										<td>Tổng doanh thu phát sinh trong kỳ</td>
										<td class="align-c">[10]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThongTinKeKhai/ct10)"/></td>
									</tr>
									<tr>
										<td class="align-c">2</td>
										<td>Tổng số thuế GTGT phải nộp </td>
										<td class="align-c">[11]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThongTinKeKhai/ct11)"/></td>
									</tr>
										<tr>
										<td class="align-c">3</td>
										<td>Tổng số thuế TNCN phải nộp </td>
										<td class="align-c">[12]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThongTinKeKhai/ct12)"/></td>
									</tr>
									
									
									</table>
										
				
				
				<div class="align-l"><i>(TNCN: Thu nhập cá nhân; GTGT: Giá trị gia tăng, DN: Doanh nghiệp)</i></div>
				
				
								<xsl:call-template name="tkhaiFooter_01TCKT_HKD"/>
							<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
		</div>	
		</div>
		<table style="page-break-inside: avoid;width:100%"/>	
					</xsl:template>	

</xsl:stylesheet>