<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader_tt89">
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
					<td class="tentkhai">
						<xsl:value-of select="translate($ttkthue/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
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
						<b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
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
			<br/>
			<table class="ttinnnt_table">
			 
				<tr>
					<td colspan="3">
						<b>[04]</b> Tổ chức có quyết toán thuế theo uỷ quyền của cá nhân được điều chuyển từ tổ chức cũ đến tổ chức mới do tổ chức cũ thực hiện sáp nhập, hợp nhất, chia, tách, chuyển đổi loại hình doanh nghiệp hoặc điều chuyển trong cùng hệ thống[<xsl:if test="$tkchinh/Header/toChucCoQTTTheoUyQuyen='true' or $tkchinh/Header/toChucCoQTTTheoUyQuyen='1'">x</xsl:if>]
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[05] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[06] Mã số thuế: </b>
						<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[07] </b> Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[08]</b> Xã/Phường/Đặc khu: <xsl:value-of select="$ttkthue/NNT/tenXaNNT"/>
					</td>
					<td colspan="2">
						<b>[09]</b> Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[10] </b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
					</td>
					
					<td>
						<b>[11]</b> E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
					</td>
				</tr>
				<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td colspan="3">
							<br/>
							<b>[12] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có): </b>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							[13] Mã số thuế: 
						</td>
					</tr>
					
					
					<tr>
						<td>
							[14]  Hợp đồng dịch vụ làm thủ tục về thuế: Số  
                        </td>
						<td colspan="2"> Ngày: 
                        </td>
					</tr>
				</xsl:if>
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="3">
							<br/>
							<b>[12] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có) </b>
							<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							[13] Mã số thuế: 
							<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
								
				
					<tr>
						<td>
							[14] Hợp đồng dịch vụ làm thủ tục về thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						</td>
						<td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
				</xsl:if>
			</table>
		</div>
		
	</xsl:template>
 <xsl:template name="tkhaiFooter_05QTT_TT89">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./.</span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%" class="align-c">
					<br/>
					<b>NGƯỜI TRỰC TIẾP THỰC HIỆN DỊCH VỤ LÀM THỦ TỤC VỀ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
			</tr>
			<tr>
				<td width="25%">
					Họ và tên: <br/>
					Chứng chỉ hành nghề số:
				</td>
				<td colspan="1" width="30%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/>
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
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="ktru" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/NVuKhauTruThue"/>
		<xsl:variable name="qtoan" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/NVuQToanThay"/>
		<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính'"/>
		<xsl:variable name="ghiChuPL" select="''"/>
		 <xsl:call-template name="tkhaiHeader_tt89">
		<xsl:with-param name="mauTKhai" select="'05/QTT-TNCN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="'(Áp dụng đối với tổ chức, cá nhân trả thu nhập chịu thuế từ tiền lương, tiền công)'"/>
	  </xsl:call-template>

		<div class="ndungtkhai_div">
           <div class="content">
		    

                      	<div> <b>I. NGHĨA VỤ KHẤU TRỪ THUẾ CỦA TỔ CHỨC, CÁ NHÂN TRẢ THU NHẬP</b> </div>	
							<br/>
							<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
						        <table class="tkhai_table">
									<tr>
										<td class="align-c"><b>STT</b></td>
										<td class="align-c"><b>Chỉ tiêu</b></td>
										<td class="align-c"><b>Mã chỉ tiêu</b></td>
										<td class="align-c"><b>Đơn vị tính</b></td>
										<td class="align-c"><b>Số người/ Số tiền</b></td>
									</tr>
									<tr>
										<td class="align-c" rowspan="2"><b>1</b></td>
										<td><b>Tổng số người lao động:</b></td>
										<td class="align-c"><b>[15]</b></td>
										<td class="align-c">Người</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($ktru/ct15)"/></td>
									</tr>
									<tr>
										<td>Trong đó: Cá nhân cư trú có hợp đồng lao động  </td>
										<td class="align-c"><b>[16]</b></td>
										<td class="align-c">Người</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($ktru/ct16)"/></td>
									</tr>
									<tr>
										<td class="align-c"><b>2</b></td>
										<td><b>Tổng số cá nhân đã khấu trừ thuế [17]=[18]+[19]</b></td>
										<td class="align-c"><b>[17]</b></td>
										<td class="align-c">Người</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($ktru/ct17)"/></td>
									</tr>
									<tr>
										<td class="align-c">2.1</td>
										<td>Cá nhân cư trú</td>
										<td class="align-c"><b>[18]</b></td>
										<td class="align-c">Người</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($ktru/ct18)"/></td>
									</tr>
									<tr>
										<td class="align-c">2.2</td>
										<td>Cá nhân không cư trú</td>
										<td class="align-c"><b>[19]</b></td>
										<td class="align-c">Người</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($ktru/ct19)"/></td>
									</tr>
									<tr>
										<td class="align-c"><b>3</b></td>
										<td>Tổng số cá nhân thuộc diện được miễn, giảm thuế theo Hiệp định tránh đánh thuế hai lần</td>
										<td class="align-c"><b>[20]</b></td>
										<td class="align-c">Người</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($ktru/ct20)"/></td>
									</tr>
									<tr>
										<td class="align-c"><b>4</b></td>
										<td><b>Tổng số cá nhân giảm trừ gia cảnh</b></td>
										<td class="align-c"><b>[21]</b></td>
										<td class="align-c">Người</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($ktru/ct21)"/></td>
									</tr>
									<tr>
										<td class="align-c"><b>5</b></td>
										<td><b>Tổng thu nhập chịu thuế trả cho cá nhân [22]=[23]+[24]</b></td>
										<td class="align-c"><b>[22]</b></td>
										<td class="align-c">VNĐ</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($ktru/ct22)"/></td>
									</tr>
									<tr>
										<td class="align-c">5.1</td>
										<td>Cá nhân cư trú</td>
										<td class="align-c"><b>[23]</b></td>
										<td class="align-c">VNĐ</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($ktru/ct23)"/></td>
									</tr>
									<tr>
										<td class="align-c">5.2</td>
										<td>Cá nhân không cư trú</td>
										<td class="align-c"><b>[24]</b></td>
										<td class="align-c">VNĐ</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($ktru/ct24)"/></td>
									</tr>
									<tr>
										<td class="align-c">5.3</td>
										<td>Trong đó: Tổng thu nhập chịu thuế từ tiền phí mua bảo hiểm nhân thọ, bảo hiểm không bắt buộc khác của doanh nghiệp bảo hiểm không thành lập tại Việt Nam cho người lao động</td>
										<td class="align-c"><b>[25]</b></td>
										<td class="align-c">VNĐ</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($ktru/ct25)"/></td>
									</tr>
									
									<tr>
										<td class="align-c"><b>6</b></td>
										<td><b>Tổng thu nhập được miễn trong kỳ [26]= [27]+[28]+[29]</b></td>
										<td class="align-c"><b>[26]</b></td>
										<td class="align-c">VNĐ</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($ktru/ct26)"/></td>
									</tr>
									<tr>
										<td class="align-c">6.1</td>
										<td>Theo quy định của Hợp đồng dầu khí</td>
										<td class="align-c"><b>[27]</b></td>
										<td class="align-c">VNĐ</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($ktru/ct27)"/></td>
									</tr>
									<tr>
										<td class="align-c">6.2</td>
										<td>Từ thực hiện nhiệm vụ khoa học, công nghệ và đổi mới sáng tạo</td>
										<td class="align-c"><b>[28]</b></td>
										<td class="align-c">VNĐ</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($ktru/ct28)"/></td>
									</tr>
									<tr>
										<td class="align-c">6.3</td>
										<td>Thu nhập của chuyên gia hỗ trợ khởi nghiệp sáng tạo </td>
										<td class="align-c"><b>[29]</b></td>
										<td class="align-c">VNĐ</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($ktru/ct29)"/></td>
									</tr>
									<tr>
										<td class="align-c"><b>8</b></td>
										<td><b>Tổng thu nhập chịu thuế trả cho cá nhân thuộc diện phải khấu trừ thuế [30]=[31]+[32]</b></td>
										<td class="align-c"><b>[30]</b></td>
										<td class="align-c">VNĐ</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($ktru/ct30)"/></td>
									</tr>
									<tr>
										<td class="align-c">8.1</td>
										<td>Cá nhân cư trú</td>
										<td class="align-c"><b>[31]</b></td>
										<td class="align-c">VNĐ</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($ktru/ct31)"/></td>
									</tr>
									<tr>
										<td class="align-c">8.2</td>
										<td>Cá nhân không cư trú</td>
										<td class="align-c"><b>[32]</b></td>
										<td class="align-c">VNĐ</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($ktru/ct32)"/></td>
									</tr>
									<tr>
										<td class="align-c">9</td>
										<td>Tổng số thuế thu nhập cá nhân đã khấu trừ [33]=[34]+[35]</td>
										<td class="align-c"><b>[33]</b></td>
										<td class="align-c">VNĐ</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($ktru/ct33)"/></td>
									</tr>
									<tr>
										<td class="align-c">9.1</td>
										<td>Cá nhân cư trú</td>
										<td class="align-c"><b>[34]</b></td>
										<td class="align-c">VNĐ</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($ktru/ct34)"/></td>
									</tr>
									<tr>
										<td class="align-c">9.2</td>
										<td>Cá nhân không cư trú</td>
										<td class="align-c"><b>[35]</b></td>
										<td class="align-c">VNĐ</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($ktru/ct35)"/></td>
									</tr>
									<tr>
										<td class="align-c">9.3</td>
										<td>Trong đó: Tổng số thuế thu nhập cá nhân đã khấu trừ trên tiền phí mua bảo hiểm nhân thọ, bảo hiểm không bắt buộc khác của doanh nghiệp bảo hiểm không thành lập tại Việt Nam cho người lao động </td>
										<td class="align-c"><b>[36]</b></td>
										<td class="align-c">VNĐ</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($ktru/ct36)"/></td>
									</tr>
									</table> 
									<br/>
									
									
									<div> <b>II. NGHĨA VỤ QUYẾT TOÁN THAY CHO CÁ NHÂN</b> </div>	
							<br/>
							<table class="tkhai_table">
									<tr>
										<td class="align-c"><b>STT</b></td>
										<td class="align-c"><b>Chỉ tiêu</b></td>
										<td class="align-c"><b>Mã chỉ tiêu</b></td>
										<td class="align-c"><b>Đơn vị tính</b></td>
										<td class="align-c"><b>Số người/ Số tiền</b></td>
									</tr>
									
									<tr>
										<td class="align-c"><b>1</b></td>
										<td>Tổng số cá nhân uỷ quyền cho tổ chức, cá nhân trả thu nhập quyết toán thay</td>
										<td class="align-c"><b>[37]</b></td>
										<td class="align-c">Người</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($qtoan/ct37)"/></td>
									</tr>
									<tr>
										<td class="align-c" rowspan="2">2</td>
										<td>Tổng số thuế thu nhập cá nhân đã khấu trừ</td>
										<td class="align-c"><b>[38]</b></td>
										<td class="align-c">VNĐ</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($qtoan/ct38)"/></td>
									</tr>
									<tr>
										<td>Trong đó: Số thuế thu nhập cá nhân đã khấu trừ tại tổ chức trước khi điều chuyển (trường hợp có đánh dấu vào chỉ tiêu [04])</td>
										<td class="align-c"><b>[39]</b></td>
										<td class="align-c">VNĐ</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($qtoan/ct39)"/></td>
									</tr>
									<tr>
										<td class="align-c">3</td>
										<td>Tổng số thuế thu nhập cá nhân  phải nộp</td>
										<td class="align-c"><b>[40]</b></td>
										<td class="align-c">VNĐ</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($qtoan/ct40)"/></td>
									</tr>
									<tr>
										<td class="align-c">4</td>
										<td>Tổng số thuế thu nhập cá nhân được miễn do cá nhân có số thuế còn phải nộp sau ủy quyền quyết toán từ 50.000 đồng trở xuống</td>
										<td class="align-c"><b>[41]</b></td>
										<td class="align-c">VNĐ</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($qtoan/ct41)"/></td>
									</tr>
									<tr>
										<td class="align-c">5</td>
										<td>Tổng số thuế thu nhập cá nhân được miễn của cá nhân là nhân lực công nghiệp công nghệ số chất lượng cao </td>
										<td class="align-c"><b>[42]</b></td>
										<td class="align-c">VNĐ</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($qtoan/ct42)"/></td>
									</tr>
									<tr>
										<td class="align-c">6</td>
										<td>Tổng số thuế thu nhập cá nhân được miễn của cá nhân là nhân lực công nghệ cao </td>
										<td class="align-c"><b>[43]</b></td>
										<td class="align-c">VNĐ</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($qtoan/ct43)"/></td>
									</tr>
									<tr>
										<td class="align-c">7</td>
										<td>Tổng số thuế thu nhập cá nhân còn phải nộp [44] = ([40] - [38] - [41]-[42]-[43]) &gt;0</td>
										<td class="align-c"><b>[44]</b></td>
										<td class="align-c">VNĐ</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($qtoan/ct44)"/></td>
									</tr>
									<tr>
										<td class="align-c">7</td>
										<td>Tổng số thuế thu nhập cá nhân đã nộp thừa  [45] = ([40] - [38] - [41]-[42]-[43]) &lt;0</td>
										<td class="align-c"><b>[45]</b></td>
										<td class="align-c">VNĐ</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($qtoan/ct45)"/></td>
									</tr>
								</table>
		</div>	
		</div>
		
<table style="page-break-inside: avoid;">
<tr>
<td>		   
	 <xsl:call-template name="tkhaiFooter_05QTT_TT89"/>
<div id="sigDiv"/>
</td>
</tr>
</table>		 
	</xsl:template>		
</xsl:stylesheet>